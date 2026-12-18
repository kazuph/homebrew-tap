class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.347"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.347/ikesu-darwin-arm64"
      sha256 "39fd66f73d866f5aa52ea4ef90b368237963a157a9d7f5c4352a817b33949627"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.347/ikesu-darwin-amd64"
      sha256 "262895fd4551c8a75b691afaee1d4a91d511fce957bcaf4d532e5c378f391432"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.347/ikesu-linux-arm64"
      sha256 "5e90711a635741eefd05737adf69d8e63da69fc90457a79f79b2b44a7145e3df"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.347/ikesu-linux-amd64"
      sha256 "3ebea78e1d94d91607f98c53a35dfcbce5a480bc9cca8d6ce39b1f2fad87e0da"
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
