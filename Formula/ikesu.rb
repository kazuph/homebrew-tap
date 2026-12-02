class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.226"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.226/ikesu-darwin-arm64"
      sha256 "1508beaf80e9249a54a5435351f7c63151bd572d72a43b700300929518c51852"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.226/ikesu-darwin-amd64"
      sha256 "1608501854144418935efbdf0609cdde4500bef03f181b9449f2f8d8c819aa25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.226/ikesu-linux-arm64"
      sha256 "8778309230d74e85fb54451ee8aa495a925eff872abf5bdddf1e14944eca1d73"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.226/ikesu-linux-amd64"
      sha256 "6297bb7765d1cf0b929527008c374527e891ebc46c9a17baf51440c5463edce3"
    end
  end

  def install
    bin.install stable.url.split("/").last => "ikesu"
    chmod 0755, bin/"ikesu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ikesu --version")
  end
end
