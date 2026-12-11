class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.300"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.300/ikesu-darwin-arm64"
      sha256 "c7227edc0d8a61a78d094a1025efa8ff98da8f5617852eedcbd7477d478ad9aa"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.300/ikesu-darwin-amd64"
      sha256 "b6b375f98d2052d5185f9fbdcd8af383133f82217aa69c5f6791f106e3c9cff6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.300/ikesu-linux-arm64"
      sha256 "2aaf43fe5bbab265b57361f92ebdaacb3c758f467b91339b1a32a255a9e0cc23"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.300/ikesu-linux-amd64"
      sha256 "c4e3f7e405a830cfe7f7710be5cd33cc3d68b1aa97463072ff4c873f076c2279"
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
