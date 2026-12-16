class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.332"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.332/ikesu-darwin-arm64"
      sha256 "083830848d4929f2725a5daacbffa16df5e2824d613b88f913c8beba24e010cc"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.332/ikesu-darwin-amd64"
      sha256 "3bee6e9fda4d52b77ada71191decd4cdd5545d5c7a2d9939c56944b8140257d9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.332/ikesu-linux-arm64"
      sha256 "3b8ed44ff167abc1cddb77ee00b39f693cafc9c76cff66859b8f6c702e0bd51e"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.332/ikesu-linux-amd64"
      sha256 "ee10ee4ce9d97c718e6025d96bda51c5b2a106299358375b2125809fd82951a0"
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
