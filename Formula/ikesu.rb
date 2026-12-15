class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.326"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.326/ikesu-darwin-arm64"
      sha256 "d357c11b64a257192f81184e6e4526b05423818b04fcbbb2ce06b4d61d324e9a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.326/ikesu-darwin-amd64"
      sha256 "759172e2a9220287c221caee431d348709fe013d2b60b6560c2c85464c965862"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.326/ikesu-linux-arm64"
      sha256 "e0b9a874a7cd611e56aa7ba6d340a3f86658553368f9086e1a79ed4f1ecfce58"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.326/ikesu-linux-amd64"
      sha256 "3de701f686f37a0339697d88e691ee9fa539c075c103a9aa005539f395bee287"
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
