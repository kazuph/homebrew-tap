class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.362"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.362/ikesu-darwin-arm64"
      sha256 "b7756c5150bdf4cfdfc88be96d3f889b6a6215531b0fbf73c2a804e64f6917d0"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.362/ikesu-darwin-amd64"
      sha256 "280370c03269b1539a8e4a3a370c2f4c8bc2b8b288a9da48eb53192f8858948d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.362/ikesu-linux-arm64"
      sha256 "95f28141172075e7a1dfdbb5378211deffa70355f29112ed64ee4070cfd06aea"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.362/ikesu-linux-amd64"
      sha256 "06ea0b11758f7c71dc6f78bd9655d2c75ba8c92698645f5add516a75f7d0caca"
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
