class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.322"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.322/ikesu-darwin-arm64"
      sha256 "42b0971ff90668a6209d3ccce0985ae30c1828eeb771312616264d7e383f1ca7"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.322/ikesu-darwin-amd64"
      sha256 "7cdb6e5b1e9203903ea1c65a4e43d89912190076c4d755b06b49532b12d9424b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.322/ikesu-linux-arm64"
      sha256 "7f06fce3f24d2f06ca30ac5a1515bf7ff68ae08aa0d132947271c68713d25b68"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.322/ikesu-linux-amd64"
      sha256 "2033e73670e8b191fb489fc7c1040ce6925c7aed0057902153ff0ede174a440d"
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
