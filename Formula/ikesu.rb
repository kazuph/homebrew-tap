class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.216"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.216/ikesu-darwin-arm64"
      sha256 "fb6619dc84262128822265723e56821c4b184e2358954f56768328340e61f054"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.216/ikesu-darwin-amd64"
      sha256 "a87aa1647e52b61827c7d78d3fc84d2bdc0417194a5082a8d7fb9b470fd9c603"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.216/ikesu-linux-arm64"
      sha256 "c11cfb0ba35a662e6602b3966435d11265e2ce2e93a0e119475c9a9ef6611763"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.216/ikesu-linux-amd64"
      sha256 "4a64baead2bff453cacf31280b079b59293fcd24171b4582ef48dfc85a412c87"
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
