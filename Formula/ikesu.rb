class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.325"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.325/ikesu-darwin-arm64"
      sha256 "7b2cdd9db7582231866821459eb07aed08fadd0586da68f8b12286a77d8872cc"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.325/ikesu-darwin-amd64"
      sha256 "8044093473bde47cbc4203089a8a61288fc455c3c8dfc86b10d8b10a25987b2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.325/ikesu-linux-arm64"
      sha256 "55b371d1797d709656be5abd717a8b3f7adcba7e1a3ddb4a3aa2612172cad7a9"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.325/ikesu-linux-amd64"
      sha256 "8cc35f1f5816a1c96edfdee05830e03172c4ba747ab1e49457df56ad9f4d9b88"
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
