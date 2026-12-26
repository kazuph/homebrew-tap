class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.411"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.411/ikesu-darwin-arm64"
      sha256 "e075b7867cdf9ced1020bccc2da2f15ce9dc1b3ce0cb6e0890a4dbc7bebad195"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.411/ikesu-darwin-amd64"
      sha256 "308ecb91ce16e03e6d60b22b2a1adefe6fd06422ddd69a99537fc9bff028429c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.411/ikesu-linux-arm64"
      sha256 "7027173bc2031a61c60e0e110f1881e0ff1df135fb02c04148b287e29df22595"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.411/ikesu-linux-amd64"
      sha256 "b22c23e7b963ff08941313601e78d7524a485f425193c394cea2ca95e498b819"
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
