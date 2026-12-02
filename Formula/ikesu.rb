class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.228"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.228/ikesu-darwin-arm64"
      sha256 "cf3503b066b593f6d167fa4025f936d5bc5a292232b26e070c3b8fc402610bb5"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.228/ikesu-darwin-amd64"
      sha256 "f11d61d221b8a7adb905701e334879c9b9734bfb9143142b03aa4b0dd72e764d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.228/ikesu-linux-arm64"
      sha256 "99b01c204bcd26b170e873fb1fb183d1144a7bfe90d5db64cb6d8a8e1cecbaa2"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.228/ikesu-linux-amd64"
      sha256 "f61b2957dc6653379912bce784306150ef39f3135d2ded11400862735028ecf2"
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
