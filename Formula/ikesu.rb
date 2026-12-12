class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.311"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.311/ikesu-darwin-arm64"
      sha256 "d6bfcc33007f48f1b9416bda36608da7bbc0423bec9c1c7b5c8822a34504f5f3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.311/ikesu-darwin-amd64"
      sha256 "8761ab0bfa51fb509c817a084a794462f77ded639a4548de5491f135cdf9c748"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.311/ikesu-linux-arm64"
      sha256 "54606813396465893ce2b0ee5e95429c5ba7d9cc76ca11fa64171c517f66edaa"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.311/ikesu-linux-amd64"
      sha256 "447e157c6a9fa1160680546e99b8cdb62ca6591743c55da79938ca0b1773a06c"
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
