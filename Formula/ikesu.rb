class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.340"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.340/ikesu-darwin-arm64"
      sha256 "056555e23f4da16fc3260f22037dd3c2dfc6a3931de72d05f36c18d63077c975"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.340/ikesu-darwin-amd64"
      sha256 "a8fc4977df86224c99159e0087c6af4a6e75e38894050f4b88734f0c54b87d5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.340/ikesu-linux-arm64"
      sha256 "e45fa6ef44e29cda72fb534b45278a447f3322810652da57ca4d5232df4be0ac"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.340/ikesu-linux-amd64"
      sha256 "c4023302ea64c68a4b22ef0b6dd498a87142e4dc3a090bfabe10200ee39836c4"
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
