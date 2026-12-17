class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.341"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.341/ikesu-darwin-arm64"
      sha256 "60601baae63efd7f2658aa09a9e47a4610d8bdf448a97c3edf24816d81571419"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.341/ikesu-darwin-amd64"
      sha256 "e8e169346417c9a84727a717e9fcf6ef8085384ccaeb17b16b85a1b486bd0ad2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.341/ikesu-linux-arm64"
      sha256 "03f1b648376e2ba0bd3548a7f64d1a9475fd7a315f23031b2ee203d22ba6c4ed"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.341/ikesu-linux-amd64"
      sha256 "a83bc3fd9222f09e3796457758f65b63c15e64ab47ec39b00480d89abfff1c40"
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
