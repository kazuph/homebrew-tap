class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.211"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.211/ikesu-darwin-arm64"
      sha256 "ef7c27a8349e4e027d4dc6118c2b471233247d552a7d18226d1136aac365292d"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.211/ikesu-darwin-amd64"
      sha256 "ae777753d70f96a0b3a212fe35730596e231378f18399252395f1a46bf4a779d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.211/ikesu-linux-arm64"
      sha256 "25801e8982a6c42aed657b16debc5f8d46f9940f555462784000b7a5df789e89"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.211/ikesu-linux-amd64"
      sha256 "7d6908d9121a4241696aab2bcedb04eaea19f06583ebbf0672af8497060a8e34"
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
