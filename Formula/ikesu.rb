class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.271"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.271/ikesu-darwin-arm64"
      sha256 "1964c536de6353dcf93f4452424f4ba74f48a27cbcf0428f7359dfddc4307831"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.271/ikesu-darwin-amd64"
      sha256 "88cbd730474c0fcdee1f0385a0648b6464e34f97147a86415b9cf54b8c7c027a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.271/ikesu-linux-arm64"
      sha256 "5492fd31c975cd6842be702daae2b97ce4a1f6c15fd58b822c2b823466bf6f34"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.271/ikesu-linux-amd64"
      sha256 "1a88465c6cbda36232954c3c98b4cdd70f16b6dc169010fc2c8066de854aa233"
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
