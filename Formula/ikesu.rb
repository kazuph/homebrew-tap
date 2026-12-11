class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.301"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.301/ikesu-darwin-arm64"
      sha256 "d1a3e843bedc5da0a66656b692e5e8ea2caf9b5a97c5027bfb1a882bc3fdb593"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.301/ikesu-darwin-amd64"
      sha256 "62b7c0cecf94fdaaf4b592aa77d0333e98bc67ac4fc32c426175626073735f38"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.301/ikesu-linux-arm64"
      sha256 "5d19641f613046e2d6a476adf2170d2c17ecd2a3c6003fe4ccfc6af5286a080b"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.301/ikesu-linux-amd64"
      sha256 "4994d4a203ecfd61ab2e719678650c8fae27fb4850156bfb63026936e4f7eca0"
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
