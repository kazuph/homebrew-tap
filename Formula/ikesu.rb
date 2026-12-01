class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.219"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.219/ikesu-darwin-arm64"
      sha256 "84e400b6e7e7485902b872c9371747a75aaba5cdb1b895e158cf60f809761ee1"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.219/ikesu-darwin-amd64"
      sha256 "c2299017cde84276792e067c0378bf92f6cfb653f898901a0c94144c1107f1ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.219/ikesu-linux-arm64"
      sha256 "49a63aebd10778e956ee04e4b33071e84fc5bfcfb2c6155768ce6fadf40f37da"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.219/ikesu-linux-amd64"
      sha256 "e0dcd3a90265b7ecf7eb5600410e9e54f4abe9f448bbfcd048e67d14d23b749c"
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
