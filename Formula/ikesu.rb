class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.350"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.350/ikesu-darwin-arm64"
      sha256 "bbf8efc80feaa3a431b634099acf714f09dac7214a08b0339e771e3a687511a7"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.350/ikesu-darwin-amd64"
      sha256 "a206df54dcba84f27bdf274a4739c83f408f0d04db1c5a2125a068798cd14510"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.350/ikesu-linux-arm64"
      sha256 "2578fb2113a876feb53d7940d6cd2ebf7f21c7cf0a3654ec9960c28b766bcf11"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.350/ikesu-linux-amd64"
      sha256 "c488a7094debb2449b4ee98f90aa60e462a4193518716e5a86b5527766e26382"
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
