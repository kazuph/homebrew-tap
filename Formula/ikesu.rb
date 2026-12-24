class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.372"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.372/ikesu-darwin-arm64"
      sha256 "93124a95aa40e73220a24b2cdac547f86107ce0301387594babd01934db882ac"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.372/ikesu-darwin-amd64"
      sha256 "9b6822cc51c8f1624c7448f5cb5e4d3176b0b6aa9f1a06b12605aa375a17ac1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.372/ikesu-linux-arm64"
      sha256 "47a79f16add9ad70fb239ad54c3c5684eaea7f9695ae243db9438dc76eb1851c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.372/ikesu-linux-amd64"
      sha256 "06f736ba5516aad48fd8dbc4cd1594c7ea8156385b3370eec360c7ffaecf6706"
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
