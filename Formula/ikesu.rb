class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.210"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.210/ikesu-darwin-arm64"
      sha256 "36a1d1cc9f7f429455df83b61d14fb799c70ea32dee5c1aa7a52b356765a65fc"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.210/ikesu-darwin-amd64"
      sha256 "dbce888b2cc307e8784bfa0bd0cd1af93cfb7b2111fdd8a9e03eaf10027c8b7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.210/ikesu-linux-arm64"
      sha256 "98abd21b4468d23a24172534b2f54a58d65cc2f574ce1f79866e75974118a28c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.210/ikesu-linux-amd64"
      sha256 "7c49088cf36669d0c0d4a8c464edf384dc070bd1555aecb0e3c4df008b2e1d41"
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
