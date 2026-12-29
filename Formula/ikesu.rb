class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.455"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.455/ikesu-darwin-arm64"
      sha256 "5007c7855b9b6252025bbcc1fe6fa23f20a366dec2843f250402aae0ed1fe209"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.455/ikesu-darwin-amd64"
      sha256 "9284e7affebb8ab213cac0f0a5176197c87abba732b4a2e07bc83c34ecc3be57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.455/ikesu-linux-arm64"
      sha256 "fa861ab7c6a1fe838d390b8e759bef5d815783bceb167da93e40b488f83b458c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.455/ikesu-linux-amd64"
      sha256 "1de7d3bc6b153f8b2d7d7faf74e4420c39f1f44cec79ca9ba5c416c9d9bf3139"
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
