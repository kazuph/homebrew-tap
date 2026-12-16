class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.333"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.333/ikesu-darwin-arm64"
      sha256 "7944e91307a101afdf9f4415ffba936556d3ce67932db5a70e0b99b893b7eabd"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.333/ikesu-darwin-amd64"
      sha256 "690a4f2cfabc9f9751ad840be2fc0d0d7d31b910a06603932a38e2e30a8004f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.333/ikesu-linux-arm64"
      sha256 "c9964d98f6096857980405136ca6db5b12126043df5f0e7b6afde3c6f8e2b0df"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.333/ikesu-linux-amd64"
      sha256 "d1064da5b9ea750672ec2e92b3d0f33b8651e64f1bb8905602913037a44b3a12"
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
