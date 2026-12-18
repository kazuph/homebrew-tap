class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.351"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.351/ikesu-darwin-arm64"
      sha256 "9ea379a5305b7d5d19a4a491f44cf958269d7fefb20b6d2c3b7d212a596a8314"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.351/ikesu-darwin-amd64"
      sha256 "1824b7085c952ae4b350de92e8fc20af2125da51db265a6142234de48b95b0fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.351/ikesu-linux-arm64"
      sha256 "255d63caefc0a294b26704a58d99aa7c00b235b2059da052d7cd470db128f118"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.351/ikesu-linux-amd64"
      sha256 "49dcb6113af192a84415e61fabf8a68a6bb3866627b43a708c3d7a3b74ed1b90"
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
