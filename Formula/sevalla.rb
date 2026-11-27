class Sevalla < Formula
  desc "Official CLI for the Sevalla cloud platform"
  homepage "https://github.com/sevalla/cli"
  version "2.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sevalla/cli/releases/download/v2.5.0/sevalla-darwin-arm64.tar.gz"
      sha256 "966cf554a942a6b165c62769189928e1fae232eeef4c7bddf8a22c7c4bc2689d"
    end
    on_intel do
      url "https://github.com/sevalla/cli/releases/download/v2.5.0/sevalla-darwin-x64.tar.gz"
      sha256 "39f6031ff8be1a80c2485276d07469630beec40839194a7e444a85da63f077f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sevalla/cli/releases/download/v2.5.0/sevalla-linux-arm64.tar.gz"
      sha256 "91c6ecf39ff546e33da6d4986496982633fce0bb41e8d9f90442962f56979566"
    end
    on_intel do
      url "https://github.com/sevalla/cli/releases/download/v2.5.0/sevalla-linux-x64.tar.gz"
      sha256 "2ee6a2eeabfb92fe380544ab47c1000df1e31e11839aac3c390d3d436b2df95e"
    end
  end

  def install
    bin.install Dir["sevalla-*"].first => "sevalla"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sevalla --version")
  end
end
