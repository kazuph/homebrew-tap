class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.244"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.244/ikesu-darwin-arm64"
      sha256 "f76d0a040b02976c8cd9e6f54bef9ab432114dc6361415cb0b089db7bce6a91c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.244/ikesu-darwin-amd64"
      sha256 "cb9420a477394ddfd5d911a94b338e6986a6d19ff2b1a40de36ce1ba4e5fc17e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.244/ikesu-linux-arm64"
      sha256 "ed20e0478745fc6f71f7c556e92a9a58e85c8c2c59b9e2c6ada1eccb2aca603c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.244/ikesu-linux-amd64"
      sha256 "4591c2bfa03db3fd0a4f3013c9ab6881d35bf6c1c9c04235701345d8cae66eed"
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
