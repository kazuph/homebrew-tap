class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.363"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.363/ikesu-darwin-arm64"
      sha256 "2fe57a2545c64c52cf90603d8e26f7ae4846df838152cfb90e81527a097f6a74"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.363/ikesu-darwin-amd64"
      sha256 "fe605bf2352da79d78bc927b6b1d5a74f842f293d437e37cb5993019a8f3d6ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.363/ikesu-linux-arm64"
      sha256 "f982c010f76d68af5916dfd3b5d19f57cfe42d685b991b9ba35d7490548fc2c9"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.363/ikesu-linux-amd64"
      sha256 "9294a1acd5fc44f66d3ba4e5bfa15ab5d7a344536dcfaba74311e1219120bd65"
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
