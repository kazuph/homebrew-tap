class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.359"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.359/ikesu-darwin-arm64"
      sha256 "817673063ea6cdcf4d6740fc35c83ccb1f412f1e06c56a0ea3c28d7355278d91"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.359/ikesu-darwin-amd64"
      sha256 "a20895ad12bbd17c67206f3b890deb94d998381545a3f171e7bc4a94e120c05d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.359/ikesu-linux-arm64"
      sha256 "8f78e8274f1af8c2e71277d577f38909443946f7ddc82a40051930870586029c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.359/ikesu-linux-amd64"
      sha256 "142a496e96a079b197bbd6cff77dc159fba6d8673be85139eae7a577c24081e6"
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
