class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.236"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.236/ikesu-darwin-arm64"
      sha256 "8e4e2c48281528a462c2598d5a6002483f8f8b1bf8fad0070e1ecb80e889c3a2"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.236/ikesu-darwin-amd64"
      sha256 "0dd90124af7484bdfafe4474a405b3722e8cd3e708819edf8801d8d269dd2c3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.236/ikesu-linux-arm64"
      sha256 "79d070a84ab26063e83581c7b4477852da77b828695950fa054ceb07f2540436"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.236/ikesu-linux-amd64"
      sha256 "9cad942ee3d1e6674a1a1595a2272d584b1cce604f0cb4c361d277adb49bea17"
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
