class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.231"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.231/ikesu-darwin-arm64"
      sha256 "a92faee8cd9b80e3ef9e4107f7e98b59332cccceccf0e32ac21ebb038487919e"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.231/ikesu-darwin-amd64"
      sha256 "bc09088a474c37421fc492e113325071f95d63a0e038373382848393f43fd8f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.231/ikesu-linux-arm64"
      sha256 "583abf2ae8fa8eb9e82be5747be79957274277692f4fd4435b305be65123c7e8"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.231/ikesu-linux-amd64"
      sha256 "9feb737c115f66d3f1133782dbe2df8a82f800600eb43cb710bce95333a3f4d5"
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
