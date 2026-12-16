class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.331"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.331/ikesu-darwin-arm64"
      sha256 "41d45e41eadc171e67cd4d33562b97241de3c98b703537f829c939c5998e13dc"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.331/ikesu-darwin-amd64"
      sha256 "c1a258bd3f316e8ffb00cbe44136f1ff4983902c7e4e2cb94083bd4a7cf02095"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.331/ikesu-linux-arm64"
      sha256 "11128e5deebfbf303d5495967ec015797dd0c5e4377640d1faccc640b85fe395"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.331/ikesu-linux-amd64"
      sha256 "fff601001c0f8662429caed711070e51b1ab05275168d0d14dc882b3062e9002"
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
