class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.302"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.302/ikesu-darwin-arm64"
      sha256 "4f072fd2de853c853ef808cb9bc1695425268833bc87f3d74f0a782ee0f4ad76"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.302/ikesu-darwin-amd64"
      sha256 "d75f48aef041d4a28a92fd71d19cdfaf2746423999db6f0c9d9923091288544b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.302/ikesu-linux-arm64"
      sha256 "9ee88720b45ce44681b8986519d74614724aca47629af55c5008570de31dd596"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.302/ikesu-linux-amd64"
      sha256 "24042ae97e62cd773407cdc9b53d825d4d137d7446d54581ba7a63d3b1c39d54"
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
