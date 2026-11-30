class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.213"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.213/ikesu-darwin-arm64"
      sha256 "fd3ae49ff2d91fbe67dc68d989cdfd81a954b6d9b22d3268917bc689ae3886f8"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.213/ikesu-darwin-amd64"
      sha256 "869a388a8d34e2947342196d85f7b56a972792497b9e83d5e9fa646685a58cf2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.213/ikesu-linux-arm64"
      sha256 "74b0f5ea3fa795282fd31a4b92afa1634132e15f6d700006b160329234e46535"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.213/ikesu-linux-amd64"
      sha256 "6f7c8735ce150bd172ce73559eb3ff981c35516e0d0ef3ff998406838f319b80"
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
