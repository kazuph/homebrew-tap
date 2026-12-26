class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.391"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.391/ikesu-darwin-arm64"
      sha256 "53178f9d02c471e159c94f77dd0b5f5473bb451bffa5ac537d2d4a531c0b9367"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.391/ikesu-darwin-amd64"
      sha256 "1e1a729773ed1a8ac29a749e09379ccb3715df4b4531b2fd90f20d551db8a45a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.391/ikesu-linux-arm64"
      sha256 "1e95c2545035260427172fd898c94cc2ed88210324d6c22d8113c68427b897bb"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.391/ikesu-linux-amd64"
      sha256 "d5302b1ca216608645c98fbf88941ba5e1a41d27e0c1a3583f275a1c685ebdc2"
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
