class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.438"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.438/ikesu-darwin-arm64"
      sha256 "00451332435304dcfc5a24c73f3a8b1ad2618e68b1783567c9c7664170d3003f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.438/ikesu-darwin-amd64"
      sha256 "6f6d171b7573170f1cc0c670d32133b21550c2edbb6d04c5657d648d8e6306ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.438/ikesu-linux-arm64"
      sha256 "e4a4c6b8cee5d70abb90c004b349f5497b3030be7974d1d5a0d72d6cca1129c3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.438/ikesu-linux-amd64"
      sha256 "d5ae7a2b1294cdc17c2ed8bf944b556648a4f9498eb47d4cc9fcd98d5dd9730f"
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
