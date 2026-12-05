class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.240"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.240/ikesu-darwin-arm64"
      sha256 "ff2b64a77037057a4f64e95f4626c2baef9751dbe0f2f2c31310e95242e448b3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.240/ikesu-darwin-amd64"
      sha256 "8b45a7b95c9182047c7297f6bb2c4c8bfada04034b0a976686f496d0a288c28f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.240/ikesu-linux-arm64"
      sha256 "0b74add5f955086190bf3a8e0e2a701e28fb12f45d3c84b17116bacb0bd51ab0"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.240/ikesu-linux-amd64"
      sha256 "fef3748f6d14837fb226fa55de1c074ab9315361e4707f5f816fd1cdbc10c765"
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
