class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.436"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.436/ikesu-darwin-arm64"
      sha256 "de6073df6cfb8016d38a734ac8246875628860fe3ac19838e1ea5f9fd96caabc"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.436/ikesu-darwin-amd64"
      sha256 "4cfb787090ae0600309cc3f0f101a04326f24b4346289ca42ad690f002ddb9ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.436/ikesu-linux-arm64"
      sha256 "e1c4263da8f71de3e189fb9a40f0e439588a0b57adbd5216ea34972b76941a4a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.436/ikesu-linux-amd64"
      sha256 "8d08ddc953d10085ee8317094b19244cee4d2edb32ae177a87a1f1e650dad228"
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
