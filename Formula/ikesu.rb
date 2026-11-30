class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.214"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.214/ikesu-darwin-arm64"
      sha256 "a1a4992a0b922dbce62ca878e7a7d1024def38696f467d000353a17b02630db3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.214/ikesu-darwin-amd64"
      sha256 "35426ade11358d39ad4e37931b8a762645a23fd36a911f2979ab33b04c012c0d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.214/ikesu-linux-arm64"
      sha256 "da6cc2a1c5d5d4b35e2c5e7d6c0b097f7f81097b7ca1363b3fff2c83bddbfb9e"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.214/ikesu-linux-amd64"
      sha256 "17aa26c410136af2019fe4ffabcfc74dc78907edebe3beb1c37b87cae95bf0e0"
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
