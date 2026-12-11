class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.298"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.298/ikesu-darwin-arm64"
      sha256 "e09b4fd3c74b8a150911c7c2a768beb2ceaeb0dc2a5e38c7e736fc8f1941ad38"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.298/ikesu-darwin-amd64"
      sha256 "69c646911febcd8bff01be945707b49391c4d68571327fcd5d88a189f9196b48"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.298/ikesu-linux-arm64"
      sha256 "efe7c26beb035f94c1e50e3a5b42052558f14a2ac4f04f7d831bd08a4dc24dc9"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.298/ikesu-linux-amd64"
      sha256 "f81c81970cb350f6b8046d0667f7a7f4fe840227833ae974f58baeca1d95c6a9"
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
