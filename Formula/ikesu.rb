class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.343"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.343/ikesu-darwin-arm64"
      sha256 "93ce04f85ebbf031579f02cbc21245d9b7e7f09d3dc4ee97e1fb841a546c05a4"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.343/ikesu-darwin-amd64"
      sha256 "57ab2e79a22e0b4f3cfe966cc72f78dfbcd401fbf7111956d4852e33fe622c35"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.343/ikesu-linux-arm64"
      sha256 "1bb9b18e19629322d68197626eeb6fdced9fe7e6894f3d6199cd2287f0d2430e"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.343/ikesu-linux-amd64"
      sha256 "f3fe4f483ff56f197ee0475776ca96fdadc5476b07ead01a9a0ca70534680d28"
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
