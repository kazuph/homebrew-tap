class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.444"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.444/ikesu-darwin-arm64"
      sha256 "97122da050eefb4b2bd9fbc13021c2dc930bc1b1395438bf6400b5ee6ba8a50d"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.444/ikesu-darwin-amd64"
      sha256 "661d47f130a00604949afa56093871f48ccb6299d78514479f356c29c4b400d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.444/ikesu-linux-arm64"
      sha256 "3a019cac1933bc0d41ff5562036bd344bcf7b8e40726a42fe5ee4308b61cfcd4"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.444/ikesu-linux-amd64"
      sha256 "0f3ed309378af6afcd9641c186c02616bbf1e122d8d68516308e5f6b7e71acef"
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
