class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.299"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.299/ikesu-darwin-arm64"
      sha256 "cca65b8b984666bb9c7977b61d18bf54857ded0ddbad6965384a4422ec39a827"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.299/ikesu-darwin-amd64"
      sha256 "c56f949c4220ae8b49c85e65e62d0c9e4a6ceae2d348529b389f69bd6346dd7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.299/ikesu-linux-arm64"
      sha256 "6398fb3d230478830120da4281b4a7522d72ac266d956eabcc804e9e18a9f2e0"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.299/ikesu-linux-amd64"
      sha256 "8fb01b28a206648d21f1a2bab7dde3eb7443d091289577ceaaf4f93bd263163e"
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
