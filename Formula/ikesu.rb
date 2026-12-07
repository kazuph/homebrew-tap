class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.246"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.246/ikesu-darwin-arm64"
      sha256 "3d6d01430647e3d68ab82f2aa1c5da0541298896db69a38f0d77abf6e6be92d3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.246/ikesu-darwin-amd64"
      sha256 "c6011bb21f31edaaa04bea1b5022128f259869684489d0f5b2f1dc708dd5cc13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.246/ikesu-linux-arm64"
      sha256 "7f9326a4c7ceceabb9ab2699aa00f86259c11fb11da4ec4f658a01c27e757663"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.246/ikesu-linux-amd64"
      sha256 "f6cfb509050dcd82e52104e19c8aee1dc07e2a936c2f973e2fb2e69bc4648033"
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
