class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.346"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.346/ikesu-darwin-arm64"
      sha256 "5a68cf4d444c1e8b78282d315307878ab32b369c49a903b344099466deb888fa"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.346/ikesu-darwin-amd64"
      sha256 "c7378e46eecb89376823c3e539eae4f3f65f74256000b2fc603e28a203529d3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.346/ikesu-linux-arm64"
      sha256 "287b1f8ba966b076ea50aab2fd35b4cc8229f684887ded161d646522128b23ff"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.346/ikesu-linux-amd64"
      sha256 "b23d76cda99d7b2bd304bf2eb7a1d85fe7cc962eaff582f4607845d4e62a52db"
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
