class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.426"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.426/ikesu-darwin-arm64"
      sha256 "d3ab13618b281c27f794d78fede11aa0239f906862af8e953d95a6d775ab49fd"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.426/ikesu-darwin-amd64"
      sha256 "17ebe2ffc64749e9f557994f1d30f8e8b7fa1e46613d947b6f50b3c76382d14a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.426/ikesu-linux-arm64"
      sha256 "49e18d6d895de16f6e315387b0b10c88807c90ac365e464577647d674aa019f2"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.426/ikesu-linux-amd64"
      sha256 "dcb500e8794aadbe2e4099eb821b04234176e71afed4adaa1d114756128af16d"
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
