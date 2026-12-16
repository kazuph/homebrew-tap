class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.336"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.336/ikesu-darwin-arm64"
      sha256 "7f8bea0f5053b31820a043521169d642b73989e094bd3ec8caad6e6a2cfcbe06"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.336/ikesu-darwin-amd64"
      sha256 "57a112dfc6c3c2c85915c818258df85b640e9926a998bf25b60a15f254cfe23a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.336/ikesu-linux-arm64"
      sha256 "f110ee3c0fa901b422a17d961b578cb41059bdd615cf1455f619ec7b6945096d"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.336/ikesu-linux-amd64"
      sha256 "99cd472713bcd8641275a567ec902488c84a001f9f7fa7d44d51a0cb4f4e660f"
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
