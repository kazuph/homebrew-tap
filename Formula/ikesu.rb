class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.327"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.327/ikesu-darwin-arm64"
      sha256 "6cbda119e8fd63c8e50483b8d91030b23d45c7b79eece9505e3362b254ad019c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.327/ikesu-darwin-amd64"
      sha256 "f43dd0090bbec9fe087a1d8fdb1db669cd19582f0153f1204f02646fb8d2912e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.327/ikesu-linux-arm64"
      sha256 "3d75b7744f07c6cc2f1086fc80e713d5198f89bdc5ca749c13f1e08ffb412452"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.327/ikesu-linux-amd64"
      sha256 "400c741f34920b2c2b49c17a01d6e402a9b0bc511f0d5f98f004d20f87072a66"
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
