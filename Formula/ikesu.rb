class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.355"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.355/ikesu-darwin-arm64"
      sha256 "7b4b80c470d9bf26275dfb78737809e1ed71c30142406283958a0e027f6c4e32"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.355/ikesu-darwin-amd64"
      sha256 "50af13c255c1e19f08b73232e8d236f87443ee96b612486c04f4c17b502c3117"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.355/ikesu-linux-arm64"
      sha256 "1101330e930d3953b8d540633ea4701e51310afa1922facc37d23c9ea4fd39fb"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.355/ikesu-linux-amd64"
      sha256 "a920ce663bb942718d511607a9562c77d3b98eaca3c9fe592152382ac0bb3fa2"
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
