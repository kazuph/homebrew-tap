class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.418"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.418/ikesu-darwin-arm64"
      sha256 "904977792d5e8abed8f63cbbfda6c34626bcaeef75fc4256371960ba38bbf9ed"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.418/ikesu-darwin-amd64"
      sha256 "23d678967f14e18796cb0dc244b6e3d7efe9f29c00bb4e70304526adf85a5d2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.418/ikesu-linux-arm64"
      sha256 "ed3062307401e78b80217deb64b9e0e29a0183dc81741fb02f6c0eb878840bd8"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.418/ikesu-linux-amd64"
      sha256 "5aec26c57e83a33e18f0a53e735e9e1e29ce8bf00b3426e571bf26a8dc03b2eb"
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
