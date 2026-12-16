class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.328"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.328/ikesu-darwin-arm64"
      sha256 "044dc230c40536993ac3d241482ed2ce1aad381225106b5ad6fb12be23a7541a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.328/ikesu-darwin-amd64"
      sha256 "5cc893e5b3023a23d38cb6565c1f9a0ccf15a27abf08d986a9fd5788e0c77909"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.328/ikesu-linux-arm64"
      sha256 "3cbf662b62461e9bfee34d0fe346aeed3aa83f7ae2d864c4601bbf0fc9443650"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.328/ikesu-linux-amd64"
      sha256 "c2ea913494c07989b0ee1785b30038222a62155fb0dbaaa3978c8c9380433865"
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
