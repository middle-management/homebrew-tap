# typed: false
# frozen_string_literal: true

class Patchlog < Formula
  desc "Append-only logs of JSON Patch sets: server and CLI client"
  homepage "https://github.com/middle-management/patchlog"
  version "0.38.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/middle-management/patchlog/releases/download/v#{version}/patchlog_v#{version}_darwin_arm64.tar.gz"
      sha256 "89f25364a6a3675b58a21d38e25d4b27c1890a08aab4fd1a4e38b38015aa168a"
    end
    on_intel do
      url "https://github.com/middle-management/patchlog/releases/download/v#{version}/patchlog_v#{version}_darwin_amd64.tar.gz"
      sha256 "068246757b2c2833787608ecc306225494e883805602aedc2f89d2e27a3639f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/middle-management/patchlog/releases/download/v#{version}/patchlog_v#{version}_linux_arm64.tar.gz"
      sha256 "2392d36bee3f8e52c8f0612b069770c0a8714cb22c5976c72aab0b0b7a4c9e34"
    end
    on_intel do
      url "https://github.com/middle-management/patchlog/releases/download/v#{version}/patchlog_v#{version}_linux_amd64.tar.gz"
      sha256 "28a88e4cb103caccdef6075d2332f45808656c2d72306464509187e1c4fa5712"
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
