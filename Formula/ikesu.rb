class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.323"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.323/ikesu-darwin-arm64"
      sha256 "53f671ad383671c07534423c4ea4baf76f23f0b0cf8b31e320c8e80218b2b815"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.323/ikesu-darwin-amd64"
      sha256 "99b1f17ad7ec49591ccc345b759804905180c31fa52740d7e6d881d2214c7c80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.323/ikesu-linux-arm64"
      sha256 "2b981676d8175d0c221a904466b1c8a48986ad3d01cb472af57fe72166b08fac"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.323/ikesu-linux-amd64"
      sha256 "d9c70971baf73254e858bcbc7ca0ed798ea2bef2b757e97819cd00b701ece168"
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
