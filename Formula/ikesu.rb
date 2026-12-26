class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.421"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.421/ikesu-darwin-arm64"
      sha256 "b37e00333d0fdc9fe517d8a9a55692aa948a120bd811a7e482dd471986e1a189"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.421/ikesu-darwin-amd64"
      sha256 "12f9d9091a71c55fdf9891e5b1cdd0c6240b8358bc2b6b004fa899292e82f415"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.421/ikesu-linux-arm64"
      sha256 "a5b7d5260f2dd2224747b6f927b4c2e3db69b7d8f16ed42e92aab310e9b38a27"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.421/ikesu-linux-amd64"
      sha256 "e3f0ae048708b03aeba33f18f2589e4041f2f237f813b1179e6f80ff84505a6d"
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
