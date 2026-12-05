class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.238"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.238/ikesu-darwin-arm64"
      sha256 "3e9a8dbbacc729ab4c7159749a4fa2a01212b371fe88f1a4c79da98e1afdab83"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.238/ikesu-darwin-amd64"
      sha256 "c74d17fa8bd4501ad2dc0291c37438e2b5b6f4ed9bdcc8b0473e0b1e16988395"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.238/ikesu-linux-arm64"
      sha256 "17b7ce6449655cf1b80c4b817890f45e1bc12fad4b86a25e151c415820fd4211"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.238/ikesu-linux-amd64"
      sha256 "c2a310d36f1b6bf4a32d9deb108bbe02ac62cb3f0f6309deb9c9ba6c3981babc"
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
