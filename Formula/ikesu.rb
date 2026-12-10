class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.276"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.276/ikesu-darwin-arm64"
      sha256 "c6afe80f0c06a547fae18c54a5a0f4645865dece14904ca1c05566f88ea3d4c0"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.276/ikesu-darwin-amd64"
      sha256 "098c5af0aa14e34b9ca24247718653190f725c00ad3e128956e40c9860ff2d87"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.276/ikesu-linux-arm64"
      sha256 "4a251f12887037d9b9a7ac0ebd08689bff7ba48e266b8c1f3e13fba4991b6677"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.276/ikesu-linux-amd64"
      sha256 "5e75e056c96910cf752a98202fa2bea922951685e8a9c91f00278c303aedb42a"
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
