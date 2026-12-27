class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.435"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.435/ikesu-darwin-arm64"
      sha256 "bb4db75e21d08455ec78498a08bfae2b5853b85d1984a295791883e038c84a64"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.435/ikesu-darwin-amd64"
      sha256 "65376e10ccecf4f7c678588422699d7ff4404a5db7dd05ba1ebe752c5ca2b766"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.435/ikesu-linux-arm64"
      sha256 "49feb935cf5a11a4b059388cd1a6a6cbab3a1ac2afb9a3f3c17bef8ec5a0318a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.435/ikesu-linux-amd64"
      sha256 "1f53e61eac76cfdfe440a98b151971c5530848c69a70d45034eb6d592ab0a1cc"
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
