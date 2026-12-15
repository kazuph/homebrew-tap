class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.324"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.324/ikesu-darwin-arm64"
      sha256 "c2b2ebc16cc71ec3fd745002762b95156dbe073d25a08a4dbfc6fba50f7a2da2"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.324/ikesu-darwin-amd64"
      sha256 "5a482a9f4dd5e1122b203aa970a36dba80f549187dedb21c15e81493d0d18300"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.324/ikesu-linux-arm64"
      sha256 "77098cf54bd4210f64f0b502dd132d494f147c283054e17b030bff2d72afc110"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.324/ikesu-linux-amd64"
      sha256 "b1027d8ef0d53646d76d43e0efe712f6010c071849b721cc5699a1ba0b72b8e4"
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
