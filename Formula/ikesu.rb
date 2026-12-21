class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.361"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.361/ikesu-darwin-arm64"
      sha256 "9a56301234e4f839c8bb1119b39ce761c7e36bd973696cd69d37202f141fdc56"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.361/ikesu-darwin-amd64"
      sha256 "c25aeee933ca7de4eaef1abe0e40e29e5d97befaafc594ef23abb8c5fb496660"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.361/ikesu-linux-arm64"
      sha256 "5b487a13cce7414bd28dd493f4833a70288bd15dea3c77fcb5fab74458d8b88f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.361/ikesu-linux-amd64"
      sha256 "67c3be5a3c6a833209629d03f024db1b4e929c23ce3284a2bc151b43b214fe14"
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
