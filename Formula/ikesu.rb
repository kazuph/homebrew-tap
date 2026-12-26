class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.416"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.416/ikesu-darwin-arm64"
      sha256 "4e47243c8968dbbfaeb6840819ad126fa8d444fb0224d482448d1ee0e9f3ad74"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.416/ikesu-darwin-amd64"
      sha256 "93aeebe5d7eb0819e3871633e1debd0eca19f14344ca368757960e9bb90001b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.416/ikesu-linux-arm64"
      sha256 "804d2ea5abaac3d433c7fa1b26ed6505a5db3ed663a01e3f5795a9b359f71f90"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.416/ikesu-linux-amd64"
      sha256 "a4dc204d9fd86009c088636b615494bf6ea7e979a94a1313d276aacc22ddbff0"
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
