class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.434"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.434/ikesu-darwin-arm64"
      sha256 "4aaa650d31eded1d1fdc14eca590612fe5411c6f183b3cf523cf66520ece3dc6"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.434/ikesu-darwin-amd64"
      sha256 "890616d2bbdaa090342d4f0eecffe412e25f68dfc3fbd4899e46636b0a1e7a6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.434/ikesu-linux-arm64"
      sha256 "834b4d5c91f440781f80bd9c868412a6eff5795d7cbfa1d6f6b59cd4fc7e1f30"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.434/ikesu-linux-amd64"
      sha256 "076599703021d0dbee3bec9278a45c029c71a43999fb1a95bdfc1dc02c93bf8f"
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
