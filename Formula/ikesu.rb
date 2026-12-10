class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.277"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.277/ikesu-darwin-arm64"
      sha256 "f8effd597e47fd77a868a454103efd1bfdac4cb2327d4b91db6d5a70ce084777"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.277/ikesu-darwin-amd64"
      sha256 "c5eeb9b05403405aae01419a041b3ef70baa9eb7cd2cf66dd7d34b4a40f1dd89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.277/ikesu-linux-arm64"
      sha256 "a6b0a6fdb571079065519cbc463ab6c5127de1eaf44df1f20d9ecd613bec1ac7"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.277/ikesu-linux-amd64"
      sha256 "32e43d70f3379c01ba5d17f3b9800397dc34a8e1199acfc3bce3a1f5221ea4f5"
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
