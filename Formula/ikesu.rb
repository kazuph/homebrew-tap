class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.339"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.339/ikesu-darwin-arm64"
      sha256 "55513accff63341e9026aed472e4710331b51c2589cd48bc8b34ba322be0dbc3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.339/ikesu-darwin-amd64"
      sha256 "0d420b20428acdac02d5035d5f0c02a0c1a94e8854013231c7079f8eb6301087"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.339/ikesu-linux-arm64"
      sha256 "57a4d80b24f8dd8ad6767ed789282f6d693f869c4ec7e8efd543ceddb93c8744"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.339/ikesu-linux-amd64"
      sha256 "dc6a96732dca2a5fb58268297ade9d449459e933e4b7c58f68c8a717917cd06c"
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
