class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.430"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.430/ikesu-darwin-arm64"
      sha256 "610ef2a3a3177985b424260c8ab66dd40b53805c84fe00cf425db7696f1a9f2f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.430/ikesu-darwin-amd64"
      sha256 "cc97c988ca2be6f3a3b5f68c05b5a8f9a73352df115e24e3e37047c97b9b1f84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.430/ikesu-linux-arm64"
      sha256 "a6cf1aefe6cc2bd8aa5e939fd07858fd9d8e586399bd6d7249585c11a81de711"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.430/ikesu-linux-amd64"
      sha256 "e5446a8783d4de7daeb09ea24e1c5f8f36f013dd3bd8afed5f7787c757f56293"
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
