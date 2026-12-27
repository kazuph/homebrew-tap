class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.439"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.439/ikesu-darwin-arm64"
      sha256 "2a62c5a23c542a05fc95b4b23ee88ca3a394b63510a26ef05c02f27ecf026a74"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.439/ikesu-darwin-amd64"
      sha256 "800c82bf7d1f1db353e2491ebf91b3a124532bd673eee183b6ed190cf5e6a684"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.439/ikesu-linux-arm64"
      sha256 "b01843931cdc9eedcb6a6ff2c32ec970db14ae9e04a1e2e95ecb0638658e5966"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.439/ikesu-linux-amd64"
      sha256 "296a7dffb92e9f83b130c30e10ba65db069ffd0c42d349f3162b9c15de5e080d"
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
