class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.243"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.243/ikesu-darwin-arm64"
      sha256 "9a1e39ef21bcd094609082bbca5f37c13fb8dcd69898995138d9705612cae420"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.243/ikesu-darwin-amd64"
      sha256 "de435c3ed3da1392fcb487712b188c9cc8a1657ea0e51546ec7e9cb42b5637e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.243/ikesu-linux-arm64"
      sha256 "da499d6a47c6580386c8cc601fdf344b28613649828f5d9be539493a2274f0ed"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.243/ikesu-linux-amd64"
      sha256 "2ea8672c0ea5aa616a87773ad366c47cdc983fd58ede8cfa23a8768bfb4920c6"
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
