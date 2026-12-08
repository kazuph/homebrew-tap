class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.261"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.261/ikesu-darwin-arm64"
      sha256 "9a2b0f1c4c2a6ab74c3e906719f5e2ff70dc1b77b3a2c6f717c6e0b146bf2fe7"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.261/ikesu-darwin-amd64"
      sha256 "7f5a204d846035999ea4a5a6fcd8621065b372b68a399d3a474eb8fc5a4fc218"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.261/ikesu-linux-arm64"
      sha256 "c15462cd8a09f8c96db26b38a4a4d667b475532ead40374a598f0ed3886956fb"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.261/ikesu-linux-amd64"
      sha256 "0ae85cf5d2a7d491827dc414033b2c528f8ee6c142ea8462bb072ef97fc79af7"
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
