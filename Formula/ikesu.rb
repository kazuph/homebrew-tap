class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.316"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.316/ikesu-darwin-arm64"
      sha256 "cedd39e517e0b59434ba6964c296674225c96445d5e149337518db3fcfc6cd2a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.316/ikesu-darwin-amd64"
      sha256 "8a05d1917f13c56d00a748ddee0a076a00a570b09c1ddbbffc13914b76ab59e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.316/ikesu-linux-arm64"
      sha256 "f17111b92e148acee7301285c59384e0323243c899e267859163e7ac3b36e4e0"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.316/ikesu-linux-amd64"
      sha256 "78bd598d68ebbfe92f346a24e025a04824237ecda2b352e0e3bbae08c894d49c"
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
