class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.282"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.282/ikesu-darwin-arm64"
      sha256 "4e340f4d94dd00412b63ac88a8f375be705432c71591e71af8cb4cbd3013a901"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.282/ikesu-darwin-amd64"
      sha256 "d7676caff1c81a001aba0aaf19c9acfaf5e9a0b6f0265a25a6a0ef0f97710004"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.282/ikesu-linux-arm64"
      sha256 "cbe22fa475b26d7bb6c968633052364b3b18988df03846ab958a60389f0cfade"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.282/ikesu-linux-amd64"
      sha256 "eec289b36baa6686c817899a3b30596047b1722d5303472e3a5060e298398753"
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
