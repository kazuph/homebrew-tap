class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.447"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.447/ikesu-darwin-arm64"
      sha256 "420869667206a2cb31b1a66a6ebd902f52a9b40918b6e94c1c0ae8c719b530fd"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.447/ikesu-darwin-amd64"
      sha256 "09b00df15407847797cd1a9f68ff6a18b80f0f3171c20e46f731c45c5e54ae08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.447/ikesu-linux-arm64"
      sha256 "d9e09f4444cad1b1f96a233d93d525e0ac7fa297f06cf44f3b0441ccc8640b0d"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.447/ikesu-linux-amd64"
      sha256 "13d4fa9a809aca56deb195045c1e7d88651ff652920314f7fcee1e4fa975fe5f"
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
