class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.230"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.230/ikesu-darwin-arm64"
      sha256 "ba7019d04f8a6350a4cf05dee2b1f038a61115356f173b536fdc4ad4a475fd9c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.230/ikesu-darwin-amd64"
      sha256 "880a6669f7e63ee6ed72fab442dcc03e2abac1bee82f030f4c4183f4201e3376"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.230/ikesu-linux-arm64"
      sha256 "d8380ed601d0f2e1e5df5868ff3b0c63f23135ecae3df41757bbbf8e6910bdd3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.230/ikesu-linux-amd64"
      sha256 "911069d1945cf26fcead591a48180b1fc332a45d86547739746dedd854f68d35"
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
