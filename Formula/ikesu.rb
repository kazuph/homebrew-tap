class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.345"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.345/ikesu-darwin-arm64"
      sha256 "79522b7ab5b0b8b3684323f4c34dcb4ebb8e2edd88376593d9d8e04f197e4e19"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.345/ikesu-darwin-amd64"
      sha256 "f5ae72986b5fee18067b2493779b7e70c2aa1d9e9bdd811ff0c0db2e1647e6b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.345/ikesu-linux-arm64"
      sha256 "6a4536f861c3c85f126d9d99de6999d570fb24308d519d162da269d720ea7be3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.345/ikesu-linux-amd64"
      sha256 "879b95c5d372b2498b80d5cd1997867d47192fe2c163d7510ef75ba93a459907"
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
