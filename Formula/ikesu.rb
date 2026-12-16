class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.334"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.334/ikesu-darwin-arm64"
      sha256 "822746364092e3117b8b14b918bdea8865a536d18fe31da076f18da8d0a64846"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.334/ikesu-darwin-amd64"
      sha256 "28849b4734e6d4de092d2a70e536006f25c2a07040f08d7e595c01f5211b807d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.334/ikesu-linux-arm64"
      sha256 "1f03238f2ef6346c8554fbb7615b5fca872e0c843bb716b6c3038a45cfb6db8c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.334/ikesu-linux-amd64"
      sha256 "40316941f3904e2cbfa4c5f11961390c9e3c85e832123e460e935bc0d5314a8d"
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
