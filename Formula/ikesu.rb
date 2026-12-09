class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.273"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.273/ikesu-darwin-arm64"
      sha256 "0f43413f3d67eeb048ce408e5c9d01990616187faeb6f2b6afaa4a9803a14d1e"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.273/ikesu-darwin-amd64"
      sha256 "31b468f4e05f88b818711536b32aba5adb233c3dfec450ecd1c57880e854d71b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.273/ikesu-linux-arm64"
      sha256 "059eab2e0591b644dd5f9cb4385689fcc68be01937bac4128090029511db9467"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.273/ikesu-linux-amd64"
      sha256 "2a07379b7faee3f24c452c37a44b776625ed0afdfc6707cfd995b05538801984"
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
