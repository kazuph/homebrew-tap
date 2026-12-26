class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.423"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.423/ikesu-darwin-arm64"
      sha256 "08457764ac6abea3ae1b51d58f34ac6b65f4f897184f23ec397207da8097ad44"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.423/ikesu-darwin-amd64"
      sha256 "68d77835bacd487e1b8a7ed5628a7bdd902dff474b67a5b81bcdaaa156d5d398"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.423/ikesu-linux-arm64"
      sha256 "ad4847aff7a875d628c2ce2f4daf7ad5fe4e57465ccf0b51c92e241c4a54d3d2"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.423/ikesu-linux-amd64"
      sha256 "e0eed435cf6f30925b9561f076d2c9a6c0ad88cc7430515360f2156972ca0423"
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
