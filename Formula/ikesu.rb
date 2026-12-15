class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.320"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.320/ikesu-darwin-arm64"
      sha256 "0f45d076d0655b4eb62238dfa0ee3ed53dd84bbe80bcd454db45c1e13b331d26"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.320/ikesu-darwin-amd64"
      sha256 "52b086c3f933b6516f7af1b6d6c6fe25848924e25b3a9ac4ec7370cbb5a53c9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.320/ikesu-linux-arm64"
      sha256 "368f5519e3069872472a99d3c5e2cf3401082517b4a74d1513ccb95049fba2c9"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.320/ikesu-linux-amd64"
      sha256 "8ab22055a2d1841d19f963dd2717ed368c57d8a277f37bcebe88b34fdbfb15e7"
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
