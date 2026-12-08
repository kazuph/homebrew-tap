class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.267"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.267/ikesu-darwin-arm64"
      sha256 "e4e0f9bd17cbff4b0e2e0a75f3b889fe20469b744298648d7ee7ac289db3f0c0"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.267/ikesu-darwin-amd64"
      sha256 "c6e0ae5476c41c21d25697f1da1d33c26f068cca36c293489294fdae47528a92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.267/ikesu-linux-arm64"
      sha256 "33072961d349395cef0ff0f5ec4b37db7d1dc073697ec3168107e90361ab545a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.267/ikesu-linux-amd64"
      sha256 "cf701835b9a259c2798362a05498349ba2312b556e63e3f461395db5ef5beb1a"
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
