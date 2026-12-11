class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.293"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.293/ikesu-darwin-arm64"
      sha256 "83f0f5f2a7b3631f8988badfb82cd22ccd5408b39ab3b4fae8bfcd300158b808"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.293/ikesu-darwin-amd64"
      sha256 "3a49cf6b1616f96b7a7ec5d5a17755cfb840ab2a39f4255ba4234025358b2226"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.293/ikesu-linux-arm64"
      sha256 "afdc0a3f87205cc21863fa91234caaf774d1298cc50c14c89d5a290e0f5bb0b7"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.293/ikesu-linux-amd64"
      sha256 "cc69ecb6e35e554ebd72147664e65e55ee6719917e5baaaf95cb3a074131fc68"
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
