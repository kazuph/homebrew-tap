class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.419"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.419/ikesu-darwin-arm64"
      sha256 "469e2151657348f7c4f0ef224e85c2f0edefa81c04b6b81b8e9c0ea65e10119f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.419/ikesu-darwin-amd64"
      sha256 "aecb26c7dba876e7fd36a53240f07d6d73fb3454995f81be68455967605c0b90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.419/ikesu-linux-arm64"
      sha256 "8a61c721207041402b72b4dd9ae70206bbeabe361e31bca8ed65f3dd6b71767d"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.419/ikesu-linux-amd64"
      sha256 "9af5016a7b66829da9daddf1926476bcf0c941e93321006ca4446038e59e7681"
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
