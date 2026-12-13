class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.315"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.315/ikesu-darwin-arm64"
      sha256 "3c38e2bdf4f18c4a75dc03f2026cf2e68a0cd642b6c4d2cd67b7b99670c45725"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.315/ikesu-darwin-amd64"
      sha256 "6912892fb1bf9b2373c7611bf72c451886a2a53a9a0eb435ba99dfb2e891b926"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.315/ikesu-linux-arm64"
      sha256 "1bd5cb4df09f7187c2ceaebf7f2129129e3e875d75f423784dec88a383322dde"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.315/ikesu-linux-amd64"
      sha256 "1386a34a623468e632624fd5a1f0abff9286b943f34f7d34b2f4b46a68069211"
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
