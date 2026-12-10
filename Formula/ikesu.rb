class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.288"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.288/ikesu-darwin-arm64"
      sha256 "34d00ed3f1aee7f2ef5ab222f05c6dfcdffe113565a048cb9ab639cd77dbd801"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.288/ikesu-darwin-amd64"
      sha256 "2a44787be98e1da12bb69a3f33dcd9edc20c7dfd4acba410205614d28964dae3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.288/ikesu-linux-arm64"
      sha256 "d2702bd18ab272a9f5ac6a82e85de2462e44ae188369f72d48eb2234fa22ae33"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.288/ikesu-linux-amd64"
      sha256 "3c03b1ff7337e8a291edc15303970bc07112a02b3073fa6e736806e69a77c71f"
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
