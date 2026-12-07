class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.248"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.248/ikesu-darwin-arm64"
      sha256 "a90821fcf90d78cbdd8913bd7c3c5aadde29e8281a7f61f091e35954bb1f5cb5"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.248/ikesu-darwin-amd64"
      sha256 "e727b07f59832ce8697ae6b64d0e067d784fdbbc3b053087793c729b35397387"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.248/ikesu-linux-arm64"
      sha256 "dd257104114bd4ffe9da4b96bd1f0f04672853f5dffd25ddad4c6e2cc80f7fb1"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.248/ikesu-linux-amd64"
      sha256 "7184e197f21eaad1a0f18ebe4741e84554cc052f2b02e0bf8037ca1db5518d91"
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
