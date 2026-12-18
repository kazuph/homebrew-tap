class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.352"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.352/ikesu-darwin-arm64"
      sha256 "98d1a07d18630dd90dc4cbdcfe4668b0cbc14586bca3c2b21f0f3f7946861cb5"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.352/ikesu-darwin-amd64"
      sha256 "67038a013b360d70d049883d54a38febb4b2cecf1c786a292e46753decd1896c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.352/ikesu-linux-arm64"
      sha256 "c8b999572b74a8514aac52fed9ed388cddf26a2d1027ad5c246da4f5545458fb"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.352/ikesu-linux-amd64"
      sha256 "dfb62aa49a5bd3e5cbaca64cf75a60cd55e2791552b415f238ba53d569e032f3"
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
