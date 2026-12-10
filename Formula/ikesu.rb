class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.278"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.278/ikesu-darwin-arm64"
      sha256 "bb07a2a4396596ad8eddeac3e374ab333a2651098de578dedb83b6dcbf0756ea"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.278/ikesu-darwin-amd64"
      sha256 "fba5f512210df2283400fd2d8045ae6e1ec539fa82790fa8e278ccce913108e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.278/ikesu-linux-arm64"
      sha256 "745b1e0915c0b1c865bbc7d1aa4a424ca22d386d8e88d532ade86a1cf9d1967a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.278/ikesu-linux-amd64"
      sha256 "169a99353f3163e08767b163856dbf10ccb0824369ec14f77b0570ee6f667bed"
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
