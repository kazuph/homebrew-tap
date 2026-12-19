class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.358"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.358/ikesu-darwin-arm64"
      sha256 "2d15d3ebc1263656fb6eb305a989aaea0a18030bf806f8a8a05e77fcf4845300"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.358/ikesu-darwin-amd64"
      sha256 "41eae8fe085c4a7f02496f7bbdbcfbeacd5be3724e3eac0b96066ade3e396167"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.358/ikesu-linux-arm64"
      sha256 "b61d4cf23a7b9c061c3014e2813a8f1e894062669c61d6900de148960a9bf9e5"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.358/ikesu-linux-amd64"
      sha256 "37dd6763e643e34c082dc5251fd3565952b1e6f1164750121f312e321d5a096c"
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
