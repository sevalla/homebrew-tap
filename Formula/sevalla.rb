class Sevalla < Formula
  desc "Official CLI for the Sevalla cloud platform"
  homepage "https://github.com/sevalla/cli"
  version "2.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sevalla/cli/releases/download/v2.5.1/sevalla-darwin-arm64.tar.gz"
      sha256 "9e7d694f92bbc5ee1d824139e19640e657842bff70486cd25038910153e6e3ae"
    end
    on_intel do
      url "https://github.com/sevalla/cli/releases/download/v2.5.1/sevalla-darwin-x64.tar.gz"
      sha256 "b379a957ab525f63b4abc700566d79e83dd7db2e705dd556432ea14f57d8dd16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sevalla/cli/releases/download/v2.5.1/sevalla-linux-arm64.tar.gz"
      sha256 "1c76ed8d98a37fac289563d184a135195414f713935006b01b7bce9926ee7a48"
    end
    on_intel do
      url "https://github.com/sevalla/cli/releases/download/v2.5.1/sevalla-linux-x64.tar.gz"
      sha256 "775e920833c924fb26a669d428a25187c478e7383eb4b16ea256425cdee24f86"
    end
  end

  def install
    bin.install Dir["sevalla-*"].first => "sevalla"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sevalla --version")
  end
end
