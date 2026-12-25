class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.375"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.375/ikesu-darwin-arm64"
      sha256 "3e9924d8f93d8cf1966cf9bbf7898fae9905bb38827ffb65e559e860032a1888"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.375/ikesu-darwin-amd64"
      sha256 "bc5b3472c51f9bb3844d1b7fd0787efe624cbbac438a89b8396b47c29d9e37b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.375/ikesu-linux-arm64"
      sha256 "023b130e4197dd7e80036aec3e05cb16a95478540b7219ed6ff7c64e1b2ae4ac"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.375/ikesu-linux-amd64"
      sha256 "0dc9093ccd8273738a6fff186612812127803ff90ee0bf5c8b501c301d9c3481"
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
