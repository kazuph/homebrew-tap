class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.422"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.422/ikesu-darwin-arm64"
      sha256 "4c2b537537cb1d4cb2118338bb006228ff015d2c684ccef7fb91cc2eb3e80f75"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.422/ikesu-darwin-amd64"
      sha256 "b676be18e0c68a981dfc1b15eae2ea896988531f829a3dbde5ef4a960ac51988"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.422/ikesu-linux-arm64"
      sha256 "9c74214c816e745dac1edc44f6159b80f79fbc5c7434371469302048b679eaaf"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.422/ikesu-linux-amd64"
      sha256 "e07d02e60f144454366d6f4feaf73762ba1d5f81c8411384351a6b917f9adfef"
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
