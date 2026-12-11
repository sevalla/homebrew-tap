class Sevalla < Formula
  desc "Official CLI for the Sevalla cloud platform"
  homepage "https://github.com/sevalla/cli"
  version "2.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sevalla/cli/releases/download/v2.6.0/sevalla-darwin-arm64.tar.gz"
      sha256 "4c4c3c66a779904972218cdfa82501bb7b5cf1b68c1a2892a900d3ed924ae238"
    end
    on_intel do
      url "https://github.com/sevalla/cli/releases/download/v2.6.0/sevalla-darwin-x64.tar.gz"
      sha256 "f9930ed0ff35306f3f4445b75961abce2b3895111070fc4be2c99bc547c2bdc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sevalla/cli/releases/download/v2.6.0/sevalla-linux-arm64.tar.gz"
      sha256 "05382d8b81af1f017d4f450a40a79e795ed71b9e0096eb059a6a3c2ce8f441c6"
    end
    on_intel do
      url "https://github.com/sevalla/cli/releases/download/v2.6.0/sevalla-linux-x64.tar.gz"
      sha256 "692ec3c9e0b6a7b88c432c75fb423be9575ead86460c9e7446e095ef6a527f93"
    end
  end

  def install
    bin.install Dir["sevalla-*"].first => "sevalla"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sevalla --version")
  end
end
