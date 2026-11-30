class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.215"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.215/ikesu-darwin-arm64"
      sha256 "62721a27fb007cefb13b993bf73394780eb26de1f72d3c2a332ea51080a301b4"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.215/ikesu-darwin-amd64"
      sha256 "150eba6261b47c40d5884d38844a482a82a5bf7881ca4d92c555e2d73a54836c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.215/ikesu-linux-arm64"
      sha256 "e03bb6ee83852fd3aa5d9e336480fa89743860c137ea07582da5350016c8a86a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.215/ikesu-linux-amd64"
      sha256 "baafec81044920c6f1315f32bb988848d833386c2a5f2decda6f5316f947be18"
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
