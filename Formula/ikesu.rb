class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.431"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.431/ikesu-darwin-arm64"
      sha256 "ff1f28c637212db06291fce50b88dbf89b2b685c9274297dbdb6bbc503698fe2"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.431/ikesu-darwin-amd64"
      sha256 "9c7e11a3b2739cf3dfde5fc2e8c1cbbf916244fa44d98371191148f1c8229fba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.431/ikesu-linux-arm64"
      sha256 "897ec8cb77751010072ed363878d7d5444ec8a3a5fa04fd98e51f9d8daffa640"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.431/ikesu-linux-amd64"
      sha256 "5b984b16be0dca225f5c5815458ecb6798365586abc2513762866ac66a3ae316"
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
