class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.242"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.242/ikesu-darwin-arm64"
      sha256 "45768d75184bc4b7f59ea27a7041be3f61763fa55a6f9e2873025cac46502375"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.242/ikesu-darwin-amd64"
      sha256 "865e1880b3de520d39bf35c1647b6be16a16b5b3bde2b0fe25a7c21bbb3deea5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.242/ikesu-linux-arm64"
      sha256 "9d42a805f0b1f97427f414f7c8b55b5d4f67287613afd02e1c750bde8e59df18"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.242/ikesu-linux-amd64"
      sha256 "2b586e796fe22e5264d8a4f7116870db97dac7366c3e6741c8357f7de72e88b1"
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
