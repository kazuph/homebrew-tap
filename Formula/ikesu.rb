class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.321"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.321/ikesu-darwin-arm64"
      sha256 "79de598ed304488c985419fecb7ec697f63cae053219c883df4372b6f429b215"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.321/ikesu-darwin-amd64"
      sha256 "0e07d6f611e20e595aa5557fd271234a62f41a2790ce4eb709ac6bac1e5020c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.321/ikesu-linux-arm64"
      sha256 "9320be21d7f50c0daa9afc23154de02d9bab711c7a7ced4ce4e8ce17e4342c75"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.321/ikesu-linux-amd64"
      sha256 "33a639c099734e2c511fb54d1dc66d248ce2f15ef62b0d8203e023b8fa7dba14"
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
