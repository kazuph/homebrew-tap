class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.232"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.232/ikesu-darwin-arm64"
      sha256 "85f9326d613bac14daab8c7c41a766df015a123b62d5dc88b59bd17ed3d605c3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.232/ikesu-darwin-amd64"
      sha256 "b5e8d49f9c2b67e02786d3517e1fa559951339e081bc012fbaf7c917695b5536"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.232/ikesu-linux-arm64"
      sha256 "0415d4da8f527c211ddd8a97514c411c4ceaacb9c9181feb837f7bda12c49f4b"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.232/ikesu-linux-amd64"
      sha256 "1e5a0302d0ca08a55f7f20ce8a3dd5798db92e5b28590cc2f01e32f3c16bd3d4"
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
