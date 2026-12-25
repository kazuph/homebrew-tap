class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.381"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.381/ikesu-darwin-arm64"
      sha256 "86d1f9b78d28b26432242597ab0b97d7211722b8bbf65ee91e4407a652616a11"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.381/ikesu-darwin-amd64"
      sha256 "7f007294d80ed97273a96a6ebdc79bb07787e0e51f06449e23b9eb678ae39477"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.381/ikesu-linux-arm64"
      sha256 "991e9ab85d18033d20fdf9c2492f4178d6f605ebf6fb0bcf0c3d7d4152f44264"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.381/ikesu-linux-amd64"
      sha256 "27f36faca42ac73f36a2ee2902123249f6245dd833e6f37758c400358fd69ac5"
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
