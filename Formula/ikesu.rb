class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.429"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.429/ikesu-darwin-arm64"
      sha256 "2899e4c17cb1a7600992cbdc5b78f733ab731f000c5d30f83e66d1c06a032ca2"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.429/ikesu-darwin-amd64"
      sha256 "2a32606da21d8c1e08fae4d63a7bcfb05ac7310f52c920bcd01160b8a3f9d9fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.429/ikesu-linux-arm64"
      sha256 "d2ff94a21cc16075372cfb696e95291c5fe13501ae998ca034147e38228ca8f9"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.429/ikesu-linux-amd64"
      sha256 "8e22523fbc5f23f8d11068be4123dcd93451ee53b699c77b52cee0e86c224d21"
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
