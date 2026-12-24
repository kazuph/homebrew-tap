class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.373"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.373/ikesu-darwin-arm64"
      sha256 "73d3e23c421edfb771f119b7386b860640b89100e4b3f8edd4079b219800e470"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.373/ikesu-darwin-amd64"
      sha256 "d0bcfd73977d81161574b6152392329d1b8649b28ee581362387f80ad8af50c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.373/ikesu-linux-arm64"
      sha256 "48fd6327c853f8ca76438f11f4287fb40e28b77e9a5ebf3062d63d0d68d21b10"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.373/ikesu-linux-amd64"
      sha256 "186b2dcc5e3fd4f1ac296c9ebc9c7575d862e76ed4bf11b47afc2af6d99f9315"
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
