class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.360"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.360/ikesu-darwin-arm64"
      sha256 "6a3785b34ea4627d11e98e69f83c3941565848fbbf7ce948e6827369d144d366"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.360/ikesu-darwin-amd64"
      sha256 "45c39cf4d56eb84f5e936889353a0dad61a70d40a0c8f1849e217689c9905a94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.360/ikesu-linux-arm64"
      sha256 "e0bb84c8fd724ebf4de532d0ce9586fd575a5dde37354203871ec4aeead844be"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.360/ikesu-linux-amd64"
      sha256 "d5034804ea79ba09512fb052ba0a5660a55d7b7c15670f2158e39242dc96ad70"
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
