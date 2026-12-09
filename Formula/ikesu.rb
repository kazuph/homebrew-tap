class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.275"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.275/ikesu-darwin-arm64"
      sha256 "e03ba6ac02efde62e11b3014cfeb44c155bb3c6a44af5c68df5e37166749d077"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.275/ikesu-darwin-amd64"
      sha256 "e6c21ade6d545869a2e54dcfd8ad47f5875a976cd07961ed4562c14d34783a33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.275/ikesu-linux-arm64"
      sha256 "f8c48537455b1a52a01ea4d8c374efb41c5f4c84c45a308d27fbacb1679c3f9a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.275/ikesu-linux-amd64"
      sha256 "9f88c0a4c01a10f27b0a6971648cc18cc1211e29244b54e1e35a8d48d61c0c11"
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
