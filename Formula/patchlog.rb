# typed: false
# frozen_string_literal: true

class Patchlog < Formula
  desc "Append-only logs of JSON Patch sets: server and CLI client"
  homepage "https://github.com/middle-management/patchlog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/middle-management/patchlog/releases/download/v0.41.0/patchlog_v0.41.0_darwin_arm64.tar.gz"
      sha256 "9f9ddf0c6b5f4bb61d67f299c0ab552ba8d91ea20e681b9e7e0a589292902ce5"
    end
    on_intel do
      url "https://github.com/middle-management/patchlog/releases/download/v0.41.0/patchlog_v0.41.0_darwin_amd64.tar.gz"
      sha256 "ffacf19ebde94f5956df003e45006f31ad9c2913de5b793046524629923944fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/middle-management/patchlog/releases/download/v0.41.0/patchlog_v0.41.0_linux_arm64.tar.gz"
      sha256 "30a7c685ed6fff60c855797d28d52665817e4b0ce5924f534c7699a0949c8633"
    end
    on_intel do
      url "https://github.com/middle-management/patchlog/releases/download/v0.41.0/patchlog_v0.41.0_linux_amd64.tar.gz"
      sha256 "99fd7610fa6ecc32082ad491c30d3550fcb3b9f068b6c0c5e4149a86b855e0fd"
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
