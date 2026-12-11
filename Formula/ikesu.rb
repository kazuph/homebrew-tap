class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.295"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.295/ikesu-darwin-arm64"
      sha256 "a262b555fa91961e8f9383e17b91bc875566f3db89baddad5643f64c3f4ca043"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.295/ikesu-darwin-amd64"
      sha256 "3f58525ab0049a8348ec0b8c0f0c8c00056b19aa90a7c04edf41558f29dedc41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.295/ikesu-linux-arm64"
      sha256 "5d20ed8226dc305595f7b67fab2e1cf3c45edc1af25512ad75b348d5279a785f"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.295/ikesu-linux-amd64"
      sha256 "6b78f1ee49b0f407bb920ca37386695043235289ff4a0b244aa0c7390bb94f0f"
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
