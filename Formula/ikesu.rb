class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.353"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.353/ikesu-darwin-arm64"
      sha256 "3b5dcf849bebba5bc4ae87fe6c31c17f3eb5966c2c00e626ab45cbe502467c6b"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.353/ikesu-darwin-amd64"
      sha256 "0c3368affbe3642b9da07f97d8e24f0b3e25d2d0b459d3e81bc543af9d02c882"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.353/ikesu-linux-arm64"
      sha256 "244f7e2521f95d1d15ac6824fd433638c1f3558454dc345fd4b17adc78ad371f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.353/ikesu-linux-amd64"
      sha256 "dedc1c1f7f63d65103e3290b0d22e932e5349bb42e3d5b924dbd1954bf081857"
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
