class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.337"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.337/ikesu-darwin-arm64"
      sha256 "0c6942c768ea9c4b3361f27772d35930085cafce75ee70e1cac4dba66d1ee153"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.337/ikesu-darwin-amd64"
      sha256 "32d6aa30a429fedcb46c80bbce7258d4e14ffb4df14dfb953a8c7a3592d12af1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.337/ikesu-linux-arm64"
      sha256 "922550d6d373baa80f6792c62485f38c2dc72d2796003404cb4c46d7409f792f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.337/ikesu-linux-amd64"
      sha256 "f1d6e1f9542794458577d705813c99b0e1d0220b5a1364f85b3bbfefdc7e23fe"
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
