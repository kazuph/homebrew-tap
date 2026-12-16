class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.335"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.335/ikesu-darwin-arm64"
      sha256 "2c47fe747f5b987a5ced898e6b820136d48cd90f6482b2206f6fc2b234c80363"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.335/ikesu-darwin-amd64"
      sha256 "3100885524dc7ff88dee483807b03e38a675c90096d299488135c8592b2866fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.335/ikesu-linux-arm64"
      sha256 "ca42f7650856d9b42f882b0196517749b906985f195dcd24090c86f13afc8337"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.335/ikesu-linux-amd64"
      sha256 "80fb71e260c8e06eced6b7b834fb161ad294c0e562957a2e09c7e174ed1286d2"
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
