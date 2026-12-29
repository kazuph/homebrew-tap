class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.456"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.456/ikesu-darwin-arm64"
      sha256 "8f03f293fb6b79eb992e78c35d159d7a1e55bf34ca4eb642f60382e55e669d96"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.456/ikesu-darwin-amd64"
      sha256 "6688fa7b9292c4002311a129e226bf793c6c7d5b8525bff4450579a627929378"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.456/ikesu-linux-arm64"
      sha256 "3b4bb62073298404ba85ad29f42541546ee87046bcd2a85691bc8e5f1fad50f8"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.456/ikesu-linux-amd64"
      sha256 "1348a3903854582895515f0f134e8af7e126027068bf754b60b326a8c897c0f6"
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
