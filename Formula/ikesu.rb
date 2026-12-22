class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.366"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.366/ikesu-darwin-arm64"
      sha256 "38ab6e36ad05a64426194232a43dc80cb43a93d1fea3d401811707e17335813b"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.366/ikesu-darwin-amd64"
      sha256 "6f207c60c9ec02bf32c7dfe418b24a853fa3fbae473f9c36e40a76bd480e1aa3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.366/ikesu-linux-arm64"
      sha256 "8c69ae2f4c4bc7797d53b9eedd2cd6cdaaec988055a0019784ad1ca687fce272"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.366/ikesu-linux-amd64"
      sha256 "50cd1b6ecf953a14350e127a679046f095dcee0a7056e3f6c6f7d99b2b8834a8"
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
