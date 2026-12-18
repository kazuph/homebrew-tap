class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.354"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.354/ikesu-darwin-arm64"
      sha256 "f5fcdfc318d972ac0495ce3024dd535f00b31078ac7e0b014e799300b3b1489a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.354/ikesu-darwin-amd64"
      sha256 "3f308f2d373f582ea6873f78005f7b43258197c00f00acac19ea6b802d007277"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.354/ikesu-linux-arm64"
      sha256 "22fb976c33270209b7dab20ce208083eafd6439af6c5f236ca1d5771cd6b6ae6"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.354/ikesu-linux-amd64"
      sha256 "50db22a21680487e3a889661000a4c40f9f2324130c7b25528f588d305e7d444"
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
