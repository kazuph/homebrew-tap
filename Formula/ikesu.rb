class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.318"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.318/ikesu-darwin-arm64"
      sha256 "3bd40f6dcab489559ded3a835a20db0c779b6fdb45183f078d09e45da656d13a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.318/ikesu-darwin-amd64"
      sha256 "e4f51034af1a5a0bcffbfdce7e43331ce6c74b2279385c50fdede07b1989588f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.318/ikesu-linux-arm64"
      sha256 "f455227004da216417f7aabb2e2af84f1750e3215535dc5bddc6d487e3d850d0"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.318/ikesu-linux-amd64"
      sha256 "617a46505ec3e6ab8dde2bb8b1d2b15d76ea159362f318d69ac914d48a68c54f"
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
