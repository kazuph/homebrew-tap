class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.433"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.433/ikesu-darwin-arm64"
      sha256 "f0c1c31757bd7a1d571967aff1be4a5985f8fa691d1cb3dd17df14cd7974d3d7"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.433/ikesu-darwin-amd64"
      sha256 "8efd166ccea2b3b62316e420950b00e568132fc2c01a4cf270fdc80ce561a6ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.433/ikesu-linux-arm64"
      sha256 "7891f739d1195870de0155f4ead66f94fffd1e029a0f8a80106f851a53abaff0"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.433/ikesu-linux-amd64"
      sha256 "60190182e9d39cda04bfe4144db45d0381193facb0b381043219b731cfefd400"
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
