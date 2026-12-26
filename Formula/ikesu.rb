class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.427"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.427/ikesu-darwin-arm64"
      sha256 "dd785674078b59b24c8ea1dbe6ebd08709e997b747b933a5012faaac58ae6f3b"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.427/ikesu-darwin-amd64"
      sha256 "953da104145f4e7d72d9edbefbd96c5189566435a43cb81199f13f2c85c32885"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.427/ikesu-linux-arm64"
      sha256 "b1f2aa9ea440a02ce94090f21e79127000d323caf6a7192fb5a630a4b0740712"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.427/ikesu-linux-amd64"
      sha256 "c28fa7035606f46c04845905a9baf8ab16d1691ee40f26533ab1eaba7a9542ee"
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
