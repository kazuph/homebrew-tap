class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.274"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.274/ikesu-darwin-arm64"
      sha256 "454d343f1907c4006d29859946510db77c5a05d3a8caaaad4044590629615982"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.274/ikesu-darwin-amd64"
      sha256 "5005429915442559a8b75cf2df6d052ccf87394993c188ad8d13ba130043897d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.274/ikesu-linux-arm64"
      sha256 "1af8a213d3cca0d258460f7f3634ab9f3aa1772245c51799ba7e1222f5b17e32"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.274/ikesu-linux-amd64"
      sha256 "66c88330bb7ce6da03ae70267c3894b45d569def7870557e6cf954a7eec894db"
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
