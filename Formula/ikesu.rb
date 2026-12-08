class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.270"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.270/ikesu-darwin-arm64"
      sha256 "a63c2f537365e2e380cef0515dc9b2a83bc1da1211dba1b4004b0fa5329a6dc6"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.270/ikesu-darwin-amd64"
      sha256 "1b50aa32ce3e2291cc74a636d030418e5032269fcc1195e7c144dbf5853f78eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.270/ikesu-linux-arm64"
      sha256 "aa0a1dd1396f48d01c9ebc202daafc4a6a90c7cfe96e63a7c939143bfc538b52"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.270/ikesu-linux-amd64"
      sha256 "e1f18f733dcb8ae1b7684227a141305ad73767ac427a8305dbca3461240f66dd"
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
