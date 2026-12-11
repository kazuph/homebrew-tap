class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.294"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.294/ikesu-darwin-arm64"
      sha256 "492521774e292a7c2b2680306d864659c2ecd9ef54f89b99bfceec574abe9caa"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.294/ikesu-darwin-amd64"
      sha256 "73462271c9bcd98d9f24b33467e643bb938cdb999b764ad47be40e4115059e71"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.294/ikesu-linux-arm64"
      sha256 "db9250858e9ff747fcb070693e7dacfd3253103410ee61be4cc52f6d12e9d964"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.294/ikesu-linux-amd64"
      sha256 "a965c505cc2b4d06f8e6e26ddfd208033bebcc7493c3151ecb7748ccd4943a27"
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
