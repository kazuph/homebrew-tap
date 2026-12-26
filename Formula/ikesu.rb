class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.417"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.417/ikesu-darwin-arm64"
      sha256 "23eefb410b1571e49032f6b41c466af5471d7a88705e2f51b58e767049cf6adc"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.417/ikesu-darwin-amd64"
      sha256 "92f77d0e1c92a5b1a1264640700f69a6f58c706e367df1f0d1ded3b9a6360d9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.417/ikesu-linux-arm64"
      sha256 "7283760d4c2bae43e8167c7dee65fc23aa9ea1657ddd10a2932403e82b1b7551"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.417/ikesu-linux-amd64"
      sha256 "9a58305929ae09ea674059b46a82aedff65e78ed8c073086ef2fe1f8825d794f"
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
