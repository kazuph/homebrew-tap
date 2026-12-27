class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.450"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.450/ikesu-darwin-arm64"
      sha256 "989b064e75ce0bc00bfc2f68576ca5c2ff919cd081c0046066a8689792b383f9"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.450/ikesu-darwin-amd64"
      sha256 "fa835a9170e5238449d015c5e63648b89fcdc97bb191ef34b00f4c4012f829e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.450/ikesu-linux-arm64"
      sha256 "ef9ba48b675a63c940446a203233343c0a9abb74c3ff209ab53a8864e05e8904"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.450/ikesu-linux-amd64"
      sha256 "3792e78cd98d4dbebd37462e75bf761985cefb9e8818c5b832d4ee64e4ce12d9"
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
