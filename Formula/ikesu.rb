class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.313"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.313/ikesu-darwin-arm64"
      sha256 "d6eb3246a1007d71445ecf0b146d7aa141e5d4fa9cca6ee6c81e664c18cf0887"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.313/ikesu-darwin-amd64"
      sha256 "d6d5b5018f25e13b7187636cf7f26910460b8479b50a551ffdd7d3b452994b19"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.313/ikesu-linux-arm64"
      sha256 "b5b7f79fd16efec9ac4468d0575837ca642a20551277d0e53131d251a32ae0d6"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.313/ikesu-linux-amd64"
      sha256 "d16440ab99ca3f6a20d7a831b8926dd6d1307a8400ec9759f29f3606a478d901"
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
