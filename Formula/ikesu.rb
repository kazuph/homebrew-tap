class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.357"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.357/ikesu-darwin-arm64"
      sha256 "3fb17666304df58948f4c1d427297be99048028b8aee80e8843ac5913d244fb4"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.357/ikesu-darwin-amd64"
      sha256 "8d3de828b298bad0701621cedb85dc6094a53369d7d3fd6a8e82f4a8edd7cde1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.357/ikesu-linux-arm64"
      sha256 "3269b7a5531936b5d5fd7867113eda7a85ee86540a04c9261f0ba171b02ceeed"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.357/ikesu-linux-amd64"
      sha256 "6f6a2eb3020aabac6e1889f8219693669e18e40eff049db791f7c5f43cc3938d"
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
