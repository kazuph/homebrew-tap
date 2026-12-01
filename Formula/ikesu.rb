class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.218"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.218/ikesu-darwin-arm64"
      sha256 "78805e99e7dba65be0a04933fd3df823734d53d5a0c40696929fa7362080640c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.218/ikesu-darwin-amd64"
      sha256 "30081f3a139ced8749c2957270c7924bd6a79a98baf33b8ab8bfb8b5de5c6861"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.218/ikesu-linux-arm64"
      sha256 "49334295f7b32013863ab7a4c871f61aa7de11bdbf0355bad40927aee7ba104a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.218/ikesu-linux-amd64"
      sha256 "a5931cf20a8191db452b03e26f1623b5b17944e7d7e68c7b28b5dc71e675acc5"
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
