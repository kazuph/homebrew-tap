class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.367"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.367/ikesu-darwin-arm64"
      sha256 "8b14d550a155231c1437ba8bf4954e0a1742e2bfe492439c34721856850878b7"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.367/ikesu-darwin-amd64"
      sha256 "6e4b8e564eeb430317a2611ca94a023ce34fb7ac8ab2c788f49c65a28ee0f7bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.367/ikesu-linux-arm64"
      sha256 "95cd6265a2eecc6ec9ec16ddf80472ba8406485e1a0e359be4a908cc42a776cb"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.367/ikesu-linux-amd64"
      sha256 "9dfe7875e8dbe38cc865af52c3309457243abc6bac7e2dbdff083f51e4de9f97"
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
