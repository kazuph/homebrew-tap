class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.239"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.239/ikesu-darwin-arm64"
      sha256 "19ad757182c5465a0e44f1cd7073712e1e5a3f8cd1cd136fe142c7fb2a6b6a8a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.239/ikesu-darwin-amd64"
      sha256 "2440405378735bf4d6be89a3805b5f79a0672c2103981007d1081eca188387ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.239/ikesu-linux-arm64"
      sha256 "e416971f204d3f52dcf5986349710bca368e27c75648cf1cdf728c92f2a88045"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.239/ikesu-linux-amd64"
      sha256 "7bc63a17bf1b146c8955477edcda54f7fc8df97923e34ece73356b698de1e405"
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
