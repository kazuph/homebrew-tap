class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.342"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.342/ikesu-darwin-arm64"
      sha256 "6c526c640ef073b244fb99120781d394bdad1fabd8f0553e501824ba289d3b36"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.342/ikesu-darwin-amd64"
      sha256 "5e253546c48cc4ec81c94b4021f579065964259c0bc70230bd7884dda17d7547"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.342/ikesu-linux-arm64"
      sha256 "8bcba0f79976eaa8e0c9d79b9b6db79ab7e38255fcf33fd23b522d87da355f94"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.342/ikesu-linux-amd64"
      sha256 "b8a749a7e1e4b996983e8a3b3cb59295ac41bc03b79ef5d7d6277a3a8afde4b4"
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
