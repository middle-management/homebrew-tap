# typed: false
# frozen_string_literal: true

class Patchlog < Formula
  desc "Append-only logs of JSON Patch sets: server and CLI client"
  homepage "https://github.com/middle-management/patchlog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/middle-management/patchlog/releases/download/v0.42.0/patchlog_v0.42.0_darwin_arm64.tar.gz"
      sha256 "421c2915af30858c3c9bea5c4bdd36445f139f382fb0417a9922495ddeab3813"
    end
    on_intel do
      url "https://github.com/middle-management/patchlog/releases/download/v0.42.0/patchlog_v0.42.0_darwin_amd64.tar.gz"
      sha256 "0ea98e1591541d08fb9674d4f45cba73872017df5b9cbda4f22af71cec52c0e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/middle-management/patchlog/releases/download/v0.42.0/patchlog_v0.42.0_linux_arm64.tar.gz"
      sha256 "348f41c53f935da1d679282137ddf1cd742176cb3d8df951612505cee083d721"
    end
    on_intel do
      url "https://github.com/middle-management/patchlog/releases/download/v0.42.0/patchlog_v0.42.0_linux_amd64.tar.gz"
      sha256 "01f3b6db20acfd85d2577abeffc10c7f6d6418f48b71d92b15283f5d3bf56ce1"
    end
  end

  def install
    # The tarball's top-level patchlog_v<version>_<os>_<arch>/ directory is
    # stripped by Homebrew on extraction.
    bin.install "patchlog"
    doc.install "README.md", "docs/SPEC.md"
    generate_completions_from_executable(bin/"patchlog", "completion")
  end

  test do
    assert_match "patchlog v#{version}", shell_output("#{bin}/patchlog --version")
  end
end
