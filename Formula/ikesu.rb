class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.229"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.229/ikesu-darwin-arm64"
      sha256 "60b59717698083f2f92a0efa5fd688c4d57f9039261965a44cb56fb2ca177188"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.229/ikesu-darwin-amd64"
      sha256 "7dd2778108d2a47fad3ce40fd61a46e46a9db071a9e0c0dfe1443323a951e030"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.229/ikesu-linux-arm64"
      sha256 "107e4403b579ff9c6fdd24037f34f12d509200d7105ed460516ff83b93a07093"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.229/ikesu-linux-amd64"
      sha256 "835c3d93ee96202121f71376c55a1fd43a319c130b6472b5f26c2793daed4a28"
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
