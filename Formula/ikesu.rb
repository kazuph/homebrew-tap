class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.424"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.424/ikesu-darwin-arm64"
      sha256 "bf0b04a5db2a88481180857495aa0931054d237ca90aef7f82331c2bdc50bdfa"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.424/ikesu-darwin-amd64"
      sha256 "ae25f551e04d10aebabf94983638e3c5a76b071b6cfbb0c48bf7c498479c7ed2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.424/ikesu-linux-arm64"
      sha256 "c17ebe1ecac72b1d5b360d8d1930be9237d9fc6207a3f06674cf90e86e36e6fb"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.424/ikesu-linux-amd64"
      sha256 "11d71e4c445af68571dcff6d7d8da297f3a71b98aa1490ac9820f3d299bc2a56"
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
