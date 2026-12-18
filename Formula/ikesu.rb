class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.348"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.348/ikesu-darwin-arm64"
      sha256 "dc49eaf87f0d4859b8bdf0a22c6cde647cac5c0de6e4754edc8a775415535123"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.348/ikesu-darwin-amd64"
      sha256 "657b96ae5e5a5a8c0ab1e2edf5c6d55fb2be48914e8dbec3f2d5f031cb2c5798"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.348/ikesu-linux-arm64"
      sha256 "c58080890aeb0eed07c937b72ea40ecc07617fde845f5d5267d28a76adb752a5"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.348/ikesu-linux-amd64"
      sha256 "8c44fb32f35751b142f0e9ee4bed0c8db76bb019174d1ec34d36444ea2980cfc"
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
