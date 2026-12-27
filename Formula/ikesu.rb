class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.428"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.428/ikesu-darwin-arm64"
      sha256 "4732d8dd1b14544727f8033a42024b8c74a32d76913ab0b243af6a3de3338227"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.428/ikesu-darwin-amd64"
      sha256 "6ba36cde66fb906325c8173ddcb78f643a3cccab6eb8fc3f2724c84fba3c7257"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.428/ikesu-linux-arm64"
      sha256 "e0d369be273a1dca58fa96c6a0863e9eaef2f03e3b77a15ff9bbd4a2edc512ae"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.428/ikesu-linux-amd64"
      sha256 "df3f1c9764fced058ba414958d1471fc89ed50a65002783281b2e06c69851837"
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
