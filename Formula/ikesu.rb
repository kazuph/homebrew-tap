class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.440"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.440/ikesu-darwin-arm64"
      sha256 "204c7ff66986c5d3ca9a6665f358f9537dfc02be59d19646e939d4902f9bc4dd"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.440/ikesu-darwin-amd64"
      sha256 "857205b4fea73c91758dae5aaed29b46475e70fb6256a2af6ab985e515009b2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.440/ikesu-linux-arm64"
      sha256 "9ed74b6be0dbfcd934f332e4477bb0c54ffdaba1df7ccf5e08723b44f2b77fb6"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.440/ikesu-linux-amd64"
      sha256 "2735f6ec404635b6977f5700b0235d248a236ebeb9d819f9764bc9541d7fc351"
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
