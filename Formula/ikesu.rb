class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.319"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.319/ikesu-darwin-arm64"
      sha256 "1e178dc1154d5b090d82d33ac28d21064749355e72212cd2122b00d6722a4eec"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.319/ikesu-darwin-amd64"
      sha256 "083f8d5a2e80b9165c9ae6de6b4695d90e1e67c65ff08c9855a6d94f298d4e16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.319/ikesu-linux-arm64"
      sha256 "919494e8ad1e521bbd42889fe7446871d2b45e9216e8e6435a9e635ece115f7f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.319/ikesu-linux-amd64"
      sha256 "d7b3cce79be644d879a922f56f7d5191b5aa36f741f542443f44944a8c61df57"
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
