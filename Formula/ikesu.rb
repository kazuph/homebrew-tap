class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.265"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.265/ikesu-darwin-arm64"
      sha256 "a3ae909cfc763349b4f10aaa0146d7c77b4da52bfef8d3d7c8855ea529f8a0a0"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.265/ikesu-darwin-amd64"
      sha256 "1dec8999367e4eee0b23cd963e765bb72f859ff6a506bfac580f677aa75a05a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.265/ikesu-linux-arm64"
      sha256 "43a3177eeb5f651de67141cc38cef01ff2e591a10a86f367eb491f65a0c6ad99"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.265/ikesu-linux-amd64"
      sha256 "280c24e8d786289a47e86391125bf6cf30cb2b683e19e11e92c2b2fdcaef481c"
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
