class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.217"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.217/ikesu-darwin-arm64"
      sha256 "10867383954652fe808030cdb89055d30c8e1c7547267f673f64dd76e8182341"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.217/ikesu-darwin-amd64"
      sha256 "ca5cb1a43afa66f16149e0393a2ac8b672ab7a81a22c96c4be65e4415c4c03de"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.217/ikesu-linux-arm64"
      sha256 "8a2a9eba754676c3c5620118a5f6a1c52a484c7011a9d59ad17636957a781712"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.217/ikesu-linux-amd64"
      sha256 "0d42db9d86f221d44e21b0e5c8f9c3ad9beb028a42d249aee771a1d25cf7c37f"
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
