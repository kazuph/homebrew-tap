class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.305"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.305/ikesu-darwin-arm64"
      sha256 "77725e1a2c3131cab7bcbae26e4221065cf019ada2f30247e482a3a5952cb2e8"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.305/ikesu-darwin-amd64"
      sha256 "aa87c769d1897c5a4aedb3dfdeaaa43c2649966e464d0e9db0207ad464c57d58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.305/ikesu-linux-arm64"
      sha256 "e9a3d7e2aeb1a453f8df8d89085eb27a564e164e2a921305ca21abd192a4a42c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.305/ikesu-linux-amd64"
      sha256 "f205774469069ab40cbdc4d4dad4f0727f752378f969a1b72ea25fe509b566eb"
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
