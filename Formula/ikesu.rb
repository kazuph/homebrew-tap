class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.460"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.460/ikesu-darwin-arm64"
      sha256 "43f97ba824ff1144f9ea3d8abd9add398d84897b9af87f5d75faa319105b35fc"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.460/ikesu-darwin-amd64"
      sha256 "f954b03643fede9a705d959a93293d30ca6d298f3b6ada49993daf900bfa5c26"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.460/ikesu-linux-arm64"
      sha256 "a095bdd6572294c7b63ebe3e85d4cb8e896a8781fe1d7267ff6d6ecc6212feed"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.460/ikesu-linux-amd64"
      sha256 "0fe043ac02230c254393f9c7546064fb5b96d38899456c942ad40f9d4fd3731e"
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
