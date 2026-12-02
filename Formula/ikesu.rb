class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.223"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.223/ikesu-darwin-arm64"
      sha256 "45dda9181a88fbfe6e87592279c6ea09fb15a7f5b0e3a4b3080584ca0fe1c9a5"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.223/ikesu-darwin-amd64"
      sha256 "61693fcc9ce06675e48448bcb3f3bfbbb2ec3b5239931f9351ae32209e539e16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.223/ikesu-linux-arm64"
      sha256 "d8ce16cb9c0a7427fe260e8b31024a992fa2eb256b1d31023c543db50b23c8f3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.223/ikesu-linux-amd64"
      sha256 "c222211ea58e16d5cf7749b930f795a288b7c5e70e92c5574b4c21cd1f55ca6b"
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
