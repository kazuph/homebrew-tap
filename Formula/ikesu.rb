class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.212"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.212/ikesu-darwin-arm64"
      sha256 "4f5445093c9676ed19296fb75395253c732ed837506e588cbfa3013ca7246ea3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.212/ikesu-darwin-amd64"
      sha256 "9c2d719053be5d636f659a45ca46c62102c48f5674133e1dcae462514f5bbe05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.212/ikesu-linux-arm64"
      sha256 "3257a6cfd0e5c6fbaad2499c84cea3d17eb994ea247830bd0d1e3656b014b107"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.212/ikesu-linux-amd64"
      sha256 "2c90eee70cd4c977143d70485533416d5687d3f4fe92ebbf573f8793a1e65dd7"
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
