class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.227"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.227/ikesu-darwin-arm64"
      sha256 "71a7e0a1e9e2d7595c12ca84eec175963e64577fcf43b2022854819b79dbdd47"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.227/ikesu-darwin-amd64"
      sha256 "44446a0318ea693ad5b62502fd59d0d1eaad1012bf976a9cb45f026d89af96ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.227/ikesu-linux-arm64"
      sha256 "3e794c0b88fd0ee7336293c5aeb70adc9f1560f8859eb0b2e082abcb40d2e94f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.227/ikesu-linux-amd64"
      sha256 "e8fcb499804f15f7fffa70eb1d9858b5d4f58568297d07aa5d9624ea9ff2f20e"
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
