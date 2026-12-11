class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.303"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.303/ikesu-darwin-arm64"
      sha256 "c32c9abbd99ae53f963567fc9c3e0b4b50514e08a665d7db536f6e09e4845671"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.303/ikesu-darwin-amd64"
      sha256 "a0e13f017038d5c8a600e79970192a0263bb84f4c64afc8e04ad30a33861db8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.303/ikesu-linux-arm64"
      sha256 "e4bbe0a23193566a55dfc039eb1eecbee2978c76151c23521f3ecf17329289d3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.303/ikesu-linux-amd64"
      sha256 "c2c2a5a1b5f7f5fffd0b908822a9993b083425407af174eed6e8faa335130c27"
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
