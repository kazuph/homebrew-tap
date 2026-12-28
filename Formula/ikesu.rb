class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.452"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.452/ikesu-darwin-arm64"
      sha256 "4c75e77ec536edadda0f57e742c034cf5b8bbc0d6e5e36cd8266cd5b25199f32"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.452/ikesu-darwin-amd64"
      sha256 "83508d42ba8c7b6232ecd8ef9b32dbe7fcfedebe4d4ff1ac40ebbdbac8762140"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.452/ikesu-linux-arm64"
      sha256 "7f1b5583916d2dc6b50d6812d3cf170257a1dd23aea3cd97339eb189cf4baaf9"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.452/ikesu-linux-amd64"
      sha256 "25b8e15cbf2745f4554bd357019b8fc7c2972573d21f65928442114a154b0935"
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
