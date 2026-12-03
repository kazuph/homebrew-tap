class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.233"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.233/ikesu-darwin-arm64"
      sha256 "e49910420bd69bdbe80ccd859b1ccf5c9b4e314b4adbe9e27b5a5b52c8ddaa6f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.233/ikesu-darwin-amd64"
      sha256 "102bd6ca254913a1256560c8dd3699b6898e19dc9358562027136b863887c763"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.233/ikesu-linux-arm64"
      sha256 "6889540f370b4c838963c22386fea4c8335ba3babe965f0872ceae312254261b"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.233/ikesu-linux-amd64"
      sha256 "48776aacf0fa690df5e9cde0273d445954b3f3d1c7cd5073b2b45127a31c5f48"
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
