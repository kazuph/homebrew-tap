class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.371"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.371/ikesu-darwin-arm64"
      sha256 "c1fadd70b852be1096c6b32ed72d9f39dae6227e5740660c1978ce302e24e4d3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.371/ikesu-darwin-amd64"
      sha256 "a948f4cad1d5dc9d8992f2f297b32a0964b0bf21368740f118452b23ea08df43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.371/ikesu-linux-arm64"
      sha256 "90d35f68dbbe70f312aff54ccf43f13a085f53805d8438ef46bd604830aae50f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.371/ikesu-linux-amd64"
      sha256 "0eb44890a13fde1ee0fe88c48b8c77ea4eb36d319e0ba18442e271ba5304412e"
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
