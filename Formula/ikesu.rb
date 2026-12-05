class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.241"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.241/ikesu-darwin-arm64"
      sha256 "7909155b9038b974a214d0f0e6a4334d65dae1d506205eb6d926b59e3d3851fd"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.241/ikesu-darwin-amd64"
      sha256 "f74cfb2e7a7e196e976b155d9d63a6319b8b3f98c15aebdfdd2bcab99b32664c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.241/ikesu-linux-arm64"
      sha256 "2a513de4ddd4fdb7647c1afc1f16788c52eb8ea5841fc26bb1f2a9ba3651df68"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.241/ikesu-linux-amd64"
      sha256 "a83c3b0ffc5c220426f679aeea4dc65a7e43bd75052a2e371f9f7101b053a1ec"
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
