# typed: false
# frozen_string_literal: true

class Ace < Formula
  desc "Append-only enCrypted Environment variables"
  homepage "https://github.com/middle-management/ace"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/middle-management/ace/releases/download/v#{version}/ace-darwin-arm64"
      sha256 "c010fdc9030f801ecfcbae5c9935d3d7851c2bb88550170036894a2f7607fd54"
    end
    on_intel do
      url "https://github.com/middle-management/ace/releases/download/v#{version}/ace-darwin-amd64"
      sha256 "ecd66506d534b3e2398dcefa85da97f1c026ca8ee0b92bf0dbce9250ecdce29f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/middle-management/ace/releases/download/v#{version}/ace-linux-arm64"
      sha256 "f7bd9dbc404fbdc612c4962c1e2c1e8f5aedaab2c50934ccef74111e913b32c8"
    end
    on_intel do
      url "https://github.com/middle-management/ace/releases/download/v#{version}/ace-linux-amd64"
      sha256 "49bee310d4081cc9ffae8d18bc94751f6d2bc07bb6132397716d2844070ae08c"
    end
  end

  def install
    bin.install Dir["*"].first => "ace"
  end

  test do
    assert_path_exists bin/"ace"
    system bin/"ace", "--help"
  end
end
