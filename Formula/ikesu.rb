class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.462"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.462/ikesu-darwin-arm64"
      sha256 "4117bcc81fa1cd8f85732f726bce3e15fe38b85acfcbd870eeeffdbd055fd796"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.462/ikesu-darwin-amd64"
      sha256 "54c8a184917e5644d0e965c227988e5239d7f4450cac92d2c9560658df2466f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.462/ikesu-linux-arm64"
      sha256 "b912f91154bd98853e9b20a6869bff57c6c98f4a6c4a8519704d1a0462afed4c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.462/ikesu-linux-amd64"
      sha256 "c9b2dba40137d8fbeceaa6f8405728497ab1289910473eceaa4aa7c3da73063f"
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
