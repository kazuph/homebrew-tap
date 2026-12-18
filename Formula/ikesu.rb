class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.356"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.356/ikesu-darwin-arm64"
      sha256 "3ab48c1c503ff4a7edffc0e6c8153a6b693a88933ded641562c38541273ffcee"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.356/ikesu-darwin-amd64"
      sha256 "c06cb5dbdb1b44204a88f3101d7a422cbafd096a843fc286e3710783c3489845"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.356/ikesu-linux-arm64"
      sha256 "b38b84b3c163aaa4077dfd6631f11d1c4fac8774122f36f551e70192ed4ec63d"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.356/ikesu-linux-amd64"
      sha256 "d8dc44550145d576a890bbeb5bd357e97ce53b0496b2cc174ffe058e6dcfdfba"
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
