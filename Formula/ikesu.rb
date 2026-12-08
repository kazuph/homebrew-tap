class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.262"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.262/ikesu-darwin-arm64"
      sha256 "6ce21396690eed41b7fea7d43189997a0a7b447e9c1a93019901b85d115768e7"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.262/ikesu-darwin-amd64"
      sha256 "6436cdc032ed8fa9da1dfde17a047923659eb29c9beb303fdf68317bfd1ed03d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.262/ikesu-linux-arm64"
      sha256 "ad43f1c1d9d75b80724ca136a080e66ac24ee151a563441d205ba9da9a9e2585"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.262/ikesu-linux-amd64"
      sha256 "0579e9552c1c59a3f2d758df8f1833a273265e80fec4d716c38719df2e0b9552"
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
