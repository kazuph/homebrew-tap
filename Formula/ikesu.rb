class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.312"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.312/ikesu-darwin-arm64"
      sha256 "22d278b5fee10a3afc2898a5e2bb76827c8661ed9dea908ad34572472dc95b11"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.312/ikesu-darwin-amd64"
      sha256 "3ab3fef4eec88d6bfd83f75c70d95615e13d4be31c868a28cd85ab28e9582465"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.312/ikesu-linux-arm64"
      sha256 "c0a710a96607d6bc124c8d4315fa5e0a23ab6f4aee693a7b349a5c0f845d9e62"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.312/ikesu-linux-amd64"
      sha256 "a33220f5e7ea3a72b22e6de9717a05a3335e27523e4477c44193bf925c22616e"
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
