class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.220"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.220/ikesu-darwin-arm64"
      sha256 "2fa7344ca34db8bc3acc3a25126b9cf3b8c3d821a6c1a0901e8d5d71f1fb2727"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.220/ikesu-darwin-amd64"
      sha256 "a2f1c0a509a2f974a2ab2f558d76f09e73379288321a1b32f86b292e765df5fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.220/ikesu-linux-arm64"
      sha256 "873cfd953b9279d120a8bb34d6e42e58787cab570dc52d39d069aef8ca1e8f8f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.220/ikesu-linux-amd64"
      sha256 "9c72163335e436cd95f57f559217e4c1766b7693db08db16b1429f76d5e9986d"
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
