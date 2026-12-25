class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.378"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.378/ikesu-darwin-arm64"
      sha256 "9bff5d58dffbc87e9df4dbc6efd2987da5366ab633c78717aaa76c27b04a87ac"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.378/ikesu-darwin-amd64"
      sha256 "3937185e6c3378d8fbe69f17e1c654c50192d468c9354095c87b9e4a7c3c5f82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.378/ikesu-linux-arm64"
      sha256 "b5b8511b0d693f799863634065adf36bb66262d9507abdd05c3add90214b17e3"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.378/ikesu-linux-amd64"
      sha256 "9bb5aca7519e8d1cb4092ccceead871ddde9de2147b21191cdab3267c74999d4"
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
