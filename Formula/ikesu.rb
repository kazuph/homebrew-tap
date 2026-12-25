class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.374"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.374/ikesu-darwin-arm64"
      sha256 "0ddcc1887cc2a0fef4484885f5d18bed7be27b097219b64fb9b65a128303eb7a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.374/ikesu-darwin-amd64"
      sha256 "3568635a07919b75c087b711c6a592a3076549316fd1d5096726cc93ba47c5c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.374/ikesu-linux-arm64"
      sha256 "2d6d252b4d2a94da2d04265497ce7ade4d0ab1b73ec9d466b781c58262e2e6ac"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.374/ikesu-linux-amd64"
      sha256 "be19714d4f905582bb51f65dce58bbd16ad3eb3b279d3dde275bd9c896a072ec"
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
