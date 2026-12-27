class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.449"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.449/ikesu-darwin-arm64"
      sha256 "5b7f5c84018b0639c77bae38ad96270fd293a60cabd8467e9e72b0c736dd5842"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.449/ikesu-darwin-amd64"
      sha256 "393d5f09e47b7be18817fe6e3c2f389fb81bc6af0114d3a6ab5f47f4e6c6c0cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.449/ikesu-linux-arm64"
      sha256 "25d4b4f241b687014cf400b4f1278d877852f4a07a27dc3f7ec059d90b5fc1ff"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.449/ikesu-linux-amd64"
      sha256 "f0a96d597c8ba175a30bcbf0eeeed2dcffd0017931bdb6597f08f69885ad7845"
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
