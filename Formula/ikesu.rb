class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.457"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.457/ikesu-darwin-arm64"
      sha256 "09cb8c495d2d96366ea85b505b9f4769d33f65307a2ff6e718a12bef6a062543"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.457/ikesu-darwin-amd64"
      sha256 "d804ca5f05a14dc17c630e55997875a5015f7cf78abf395d349dbd1586901033"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.457/ikesu-linux-arm64"
      sha256 "d4837c8dad81f75e69ae0163364f3475f892003887193c1dbbbf692dfcd96187"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.457/ikesu-linux-amd64"
      sha256 "5b8b5f711c8118a92aa9f791ba52794ffa62b947078b36744091e33947ed1fe2"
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
