class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.296"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.296/ikesu-darwin-arm64"
      sha256 "42ec1125c508c9f60c31f26d4e074259d6166364e13802d9a534d9bac8e4f8c3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.296/ikesu-darwin-amd64"
      sha256 "24f026dd25290b1c4590aaa817f3aeaf253d4dee69d034daf9f96c31197feef2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.296/ikesu-linux-arm64"
      sha256 "f0e09fd37a6b2d8c208e8e23a95968b30706eb124500331093b9f16054a49b68"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.296/ikesu-linux-amd64"
      sha256 "4f15915eb6ad56c464600f1c28ab2ff0a8b302a22669f3e2592375717a7cd4f0"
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
