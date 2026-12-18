class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.344"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.344/ikesu-darwin-arm64"
      sha256 "e4ed2d0e6bfb7eb4d665be4f57c387697263acce774b4f2fb2a2207a66cbb414"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.344/ikesu-darwin-amd64"
      sha256 "a6962fdb34f25244e02e54bc9886591b836a682bca6a00ffdfb4c3239a29a891"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.344/ikesu-linux-arm64"
      sha256 "9c199eb28fbdaea623b02a758bf603292e3814f270eb55f9ec4de8e61869cdc8"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.344/ikesu-linux-amd64"
      sha256 "9831cd0bbef13bf4b42b694b83b28fde877e76ea246e1bd7f326b398246d871d"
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
