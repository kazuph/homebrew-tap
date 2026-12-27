class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.437"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.437/ikesu-darwin-arm64"
      sha256 "5c6bccaa8439e4cfae9e25758b8431271c2439e023d378d0c812ba7d773e684a"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.437/ikesu-darwin-amd64"
      sha256 "96e15876ac341d96626aaee433066606e34de32b55ea7a0b6ed20688b3cd7a4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.437/ikesu-linux-arm64"
      sha256 "6371f61cf197a39efbb0b56d08c7b5da2eeffe4a18f6d7208e79701045a2077d"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.437/ikesu-linux-amd64"
      sha256 "408b973d3a340c8d73a4fe82183a57f10676ae9355413fb17779f2488e2b52f0"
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
