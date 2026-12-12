class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.314"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.314/ikesu-darwin-arm64"
      sha256 "3ce0f1fb1b5d6405b9e1370bfd48ca59df39da31a2dfefb1823cc1b67851077f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.314/ikesu-darwin-amd64"
      sha256 "4891c63b38c0f17cfd03331fd459317371bfe78299fa6096ac7cf690bfb3f943"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.314/ikesu-linux-arm64"
      sha256 "63cb448a45c1c5d06320819b3e8a60830274b8bd688ac9e2cd7cf37241add89a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.314/ikesu-linux-amd64"
      sha256 "9276a603148d1397e495fad066f7c38c8ed184bab7f137ee7874a760f1c8ffcd"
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
