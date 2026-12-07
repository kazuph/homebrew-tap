class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.255"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.255/ikesu-darwin-arm64"
      sha256 "e89d7724ab094377433b69e6437bf84db8d576c72cd29e3cfc5bf66f10f684b8"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.255/ikesu-darwin-amd64"
      sha256 "bfdfe7230fe62dd018b08d6640962f90949c89cedd77a298aaf0f007df9143a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.255/ikesu-linux-arm64"
      sha256 "529c85332bd5fb1d30385a24986bc632957969f626a08bc686dc8f4829052c42"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.255/ikesu-linux-amd64"
      sha256 "ee9306671ea30c394df1425e7a0d3a106dad7111fdea3487b4b965c3172cec4f"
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
