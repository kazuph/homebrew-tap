class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.310"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.310/ikesu-darwin-arm64"
      sha256 "5f88a7164f0ba63d96f6dbbe15eaddc76b7c0cdc0c85db0446cc0a86bb84fa60"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.310/ikesu-darwin-amd64"
      sha256 "2aae149a32c87ff9dec0fcba258912b2ca00d12ae4a647aa51a386e138d23843"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.310/ikesu-linux-arm64"
      sha256 "5d595fdfe1aab08f7b92f06c9b8eeb946d482f038959f3a5bd2083742d37e4e2"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.310/ikesu-linux-amd64"
      sha256 "c08da214cfd0c58b7517bf51f36a0a5fd0b12da29dff6adaf46d21ef3767f9d7"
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
