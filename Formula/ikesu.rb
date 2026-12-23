class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.369"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.369/ikesu-darwin-arm64"
      sha256 "965b8df45547e5d2e07ee0ea0ab756affabebd34b4b6eb91dc54acd307ed153e"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.369/ikesu-darwin-amd64"
      sha256 "917fe4a2c2b9c0e8ecc9492b67af6737386aced90ed17120d57aaf773e550fa7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.369/ikesu-linux-arm64"
      sha256 "451139582e06659040027f2e428f54148f9879909b069b6e60753faf921cef4b"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.369/ikesu-linux-amd64"
      sha256 "94b22076125efd7325fb41f059ed118b931f793524cc7b3437b2440d80071151"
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
