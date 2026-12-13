class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.317"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.317/ikesu-darwin-arm64"
      sha256 "b913ce4f5c262115618c0702f8224afb8de58d0e8209b0f9515f6da23dd7f978"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.317/ikesu-darwin-amd64"
      sha256 "4d0c00b357bb80459feb697206f8ca1adfdce9251b2ccfb4c91809c3afe855db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.317/ikesu-linux-arm64"
      sha256 "b32d4b509c36296a38e16d12c4ace81cf7c6615bffc4f3a49888831310560577"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.317/ikesu-linux-amd64"
      sha256 "38d099b7a606405743d6cf58a6adadf31a3f7b02bdc4b0cac05ba30d0ff702ab"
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
