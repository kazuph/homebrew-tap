class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.222"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.222/ikesu-darwin-arm64"
      sha256 "b9d7a45d9f0769e5aad4c96257310824316b234fdb2ab3e958ff5593ed4572a7"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.222/ikesu-darwin-amd64"
      sha256 "f9c79e10bc3eb806e53e42f94f818a10374b5d439ea0a64e6c96d70110e18e0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.222/ikesu-linux-arm64"
      sha256 "086c7bdc110a5d937ed28c05229ed1f07886070354f840a3f7d9192bbe536192"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.222/ikesu-linux-amd64"
      sha256 "8101813635fe038e5b06364b4220afcc7efd8566d097f5fc8248568902354186"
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
