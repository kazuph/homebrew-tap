class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.461"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.461/ikesu-darwin-arm64"
      sha256 "534cd89d762b3d97a08b4b29a767f1f7786251d5b7b58f5e48bc1007e31f0860"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.461/ikesu-darwin-amd64"
      sha256 "6029f8cbc6602e429a2fe7d5746c2843829b9937c501309820f10ae978e1a8a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.461/ikesu-linux-arm64"
      sha256 "caa8629966bd3663a7acf60e01b04dcb4c4852004effddb8e2b937fa2cba5a3e"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.461/ikesu-linux-amd64"
      sha256 "9e076ef557247610903736524d9733df0789a9024a404ac18bd08d2fce164f98"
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
