#!/usr/bin/env bash
# bump-versions.sh — check each formula/cask upstream GitHub repo for a newer
# release and rewrite the file's version + sha256 placeholders.
#
# After this script runs, update-shas.sh fills in the real hashes.
#
# Usage:
#   ./bump-versions.sh                  # scan all formulas and casks
#   ./bump-versions.sh Formula/ace.rb   # scan one
#   ./bump-versions.sh Casks/foo.rb     # scan one
#
# Requires: curl, awk, sed. Optional: GITHUB_TOKEN env var to avoid rate limits.

set -euo pipefail

if ! command -v curl >/dev/null
then
  echo "curl is required" >&2
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AWK_SCRIPT="${SCRIPT_DIR}/bump-versions.awk"

# Sets latest_tag to the repo's latest release tag, or "" if it can't be read.
# (A variable rather than stdout, so callers needn't use a command
# substitution, which would turn off set -e inside the function.)
api_latest_tag()
{
  local repo="$1"
  local auth=()
  if [[ -n "${GITHUB_TOKEN:-}" ]]
  then
    auth=(-H "Authorization: Bearer ${GITHUB_TOKEN}")
  fi
  local body
  body="$(curl -sSL --fail "${auth[@]}" \
    -H "Accept: application/vnd.github+json" \
    "https://api.github.com/repos/${repo}/releases/latest" 2>/dev/null)" || body=""
  latest_tag="$(printf '%s\n' "${body}" | awk -F'"' '/"tag_name":/ {print $4; exit}')"
}

bump_one()
{
  local formula="$1"
  echo "==> ${formula}"

  # An explicit `# upstream: owner/repo` comment wins, so a recipe whose
  # homepage is a project domain rather than its repo can still be bumped.
  # Otherwise fall back to a github.com homepage.
  local repo
  repo="$(awk '/^[[:space:]]*#[[:space:]]*upstream:[[:space:]]*/ {sub(/.*upstream:[[:space:]]*/, ""); sub(/[[:space:]]*$/, ""); print; exit}' "${formula}")"

  if [[ -z "${repo}" ]]
  then
    local homepage
    homepage="$(awk -F'"' '/^[[:space:]]*homepage "/ {print $2; exit}' "${formula}")"
    if [[ -z "${homepage}" ]]
    then
      echo "   no homepage and no '# upstream:' hint, skipping" >&2
      return
    fi
    if [[ "${homepage}" != https://github.com/* ]]
    then
      echo "   homepage not github and no '# upstream: owner/repo' hint, skipping" >&2
      return
    fi
    repo="${homepage#https://github.com/}"
  fi
  repo="${repo%/}"

  # Casks carry a version line; formulas write the version into their URLs
  # (Homebrew's audit rejects a version it can read from the URL), so read
  # it from the first release URL there.
  local current latest
  current="$(awk -F'"' '/^[[:space:]]*version "/ {print $2; exit}' "${formula}")"
  if [[ -z "${current}" ]]
  then
    current="$(awk -F'"' '/^[[:space:]]*url "/ {print $2; exit}' "${formula}" | sed -nE 's|.*/releases/download/v?([^/]+)/.*|\1|p')"
  fi
  if [[ -z "${current}" ]]
  then
    echo "   could not read the current version, skipping" >&2
    return
  fi
  api_latest_tag "${repo}"
  latest="${latest_tag#v}"

  if [[ -z "${latest}" ]]
  then
    echo "   could not resolve latest tag, skipping" >&2
    return
  fi

  echo "   current=${current} latest=${latest}"
  if [[ "${current}" == "${latest}" ]]
  then
    echo "   up to date"
    return
  fi

  local sed_i=(-i)
  if ! sed --version >/dev/null 2>&1
  then
    sed_i=(-i '')
  fi
  # The version line (casks), or the version wherever it appears in a URL
  # (formulas: the release tag and often the asset name), not where it is
  # part of a longer number.
  local current_re="${current//./\\.}"
  sed "${sed_i[@]}" -E \
    -e 's|^([[:space:]]*version )"[^"]+"|\1"'"${latest}"'"|' \
    -e '/^[[:space:]]*url "/ s/(^|[^0-9.])'"${current_re}"'([^0-9]|$)/\1'"${latest}"'\2/g' \
    "${formula}"

  local tmp
  tmp="$(mktemp)"
  awk -v ver="${latest}" -f "${AWK_SCRIPT}" "${formula}" "${formula}" >"${tmp}"
  mv "${tmp}" "${formula}"

  echo "   bumped to ${latest}"
}

if [[ $# -gt 0 ]]
then
  for f in "$@"; do bump_one "${f}"; done
else
  shopt -s nullglob
  for f in Formula/*.rb Casks/*.rb; do bump_one "${f}"; done
fi
