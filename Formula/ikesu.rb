class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.338"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.338/ikesu-darwin-arm64"
      sha256 "b3e61d78a1125437233028307f0f19814549a6ba46d1bfe8c508466df386c6fd"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.338/ikesu-darwin-amd64"
      sha256 "67b9eb7e42cae78fb76f766ee6ebed80aabb1187143a5df983b915dd6b39036f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.338/ikesu-linux-arm64"
      sha256 "32d037dca36ea2efb26c50403b9d1b3f409f39825747d2fb31253e0827519c27"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.338/ikesu-linux-amd64"
      sha256 "b385a9fa62d6eda3bba3e5b083983901fdb0aca294eb8f7bd3bf9ee20a748726"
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
