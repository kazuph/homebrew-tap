class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.458"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.458/ikesu-darwin-arm64"
      sha256 "044522098b12f4a463a9bdff6cdc98ed2c77170ac746c3bc0d3429517a1458d5"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.458/ikesu-darwin-amd64"
      sha256 "180751ed66c325dbd6ef239cce17fbc5750ab3163f5501c1fd32f5cf89939a70"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.458/ikesu-linux-arm64"
      sha256 "aef3add15e7e20bf4fe4bdb2423bb8915a9d7d2f5ac4b188ebf888b65086f36d"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.458/ikesu-linux-amd64"
      sha256 "73d4c12e9290a2a4d6128f3541dd1919738c8539a240679124b9fd9066d121e2"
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
