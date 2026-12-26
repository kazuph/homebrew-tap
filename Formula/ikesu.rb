class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.420"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.420/ikesu-darwin-arm64"
      sha256 "d8c6f837a668d1bd62f87353bdbbdccda39991e2ad2ed7bc607f20512bc7707e"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.420/ikesu-darwin-amd64"
      sha256 "7658e4cd8123e8daf0d904d86730deaf167eb608d40e8427c946dce09f63880b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.420/ikesu-linux-arm64"
      sha256 "10cd9487c240a7a5c0fb6d238de5d16eb51d6aa35efc7010a35080a1e715e310"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.420/ikesu-linux-amd64"
      sha256 "090ec0fe2c8763f085daaa26c5428531b0dbe46a4847d397e7b6f5c1e279b1a6"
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
