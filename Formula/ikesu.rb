class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.441"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.441/ikesu-darwin-arm64"
      sha256 "acda1babae19ce789174d3f79c9f9276f271184dfba3b817369c4fc002429478"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.441/ikesu-darwin-amd64"
      sha256 "b0d86aab147629f15de3701561a4ff6cd9dad59ce1d44d64f124f36c5ea3ff8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.441/ikesu-linux-arm64"
      sha256 "df33ee3f897733bec6903cd02e218aa4b7393e5e98bc7a591a79d2b7592cd2a9"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.441/ikesu-linux-amd64"
      sha256 "d628f5fa6160472472dd2d8e9ca14717c9388337ffb6c645354df2abfb16cdcf"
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
