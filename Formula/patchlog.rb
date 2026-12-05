# typed: false
# frozen_string_literal: true

class Patchlog < Formula
  desc "Append-only logs of JSON Patch sets: server and CLI client"
  homepage "https://github.com/middle-management/patchlog"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/middle-management/patchlog/releases/download/v0.39.0/patchlog_v0.39.0_darwin_arm64.tar.gz"
      sha256 "7c57fdcb1e26ae1f13d0a7ab0b6c5394061aa1250075c3fd0f394ce5e181684b"
    end
    on_intel do
      url "https://github.com/middle-management/patchlog/releases/download/v0.39.0/patchlog_v0.39.0_darwin_amd64.tar.gz"
      sha256 "4e4af9ff38d4d9f15379caa69ba9f14a21cbefdf2785125e6646726b820921ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/middle-management/patchlog/releases/download/v0.39.0/patchlog_v0.39.0_linux_arm64.tar.gz"
      sha256 "cea275f49a7de5dd9684d76fcf279e176db599fb40823bcca19513c0364d3e69"
    end
    on_intel do
      url "https://github.com/middle-management/patchlog/releases/download/v0.39.0/patchlog_v0.39.0_linux_amd64.tar.gz"
      sha256 "a5b9daa2c9709e0fa582938f2dcdad27e505c542e5a9e809ecb621e8833f4b0e"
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
