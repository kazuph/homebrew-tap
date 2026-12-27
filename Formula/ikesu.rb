class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.432"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.432/ikesu-darwin-arm64"
      sha256 "e70e2c5772789f9ead4a24aa959f9cbe6447f35101af47b302db854586d2a102"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.432/ikesu-darwin-amd64"
      sha256 "5627531cc093b5a61ef474358f8537ea442625e9a8503d8c7dada5298dde58d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.432/ikesu-linux-arm64"
      sha256 "8262bceacb61ce3416a8cd1d2b8862fdbe6cb398153684029882a69cee462f4f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.432/ikesu-linux-amd64"
      sha256 "7f085b15fd283d58baea82bb3d57d2345675f3fa69999d1162468ada3235ff72"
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
