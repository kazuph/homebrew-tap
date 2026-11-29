class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.209"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.209/ikesu-darwin-arm64"
      sha256 "a0350c133f3324dce16bfc5bf35bf8ab96fd7467b3f8c761c12a381a2fb4acd4"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.209/ikesu-darwin-amd64"
      sha256 "8a4ebee48b5e376eab522880ac038719dedf31e56cef16565b6cccde210331c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.209/ikesu-linux-arm64"
      sha256 "4396473c0cef38c36315f70c7faa5d9fc136f6ce55c93fe4ce742bfc794b153c"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.209/ikesu-linux-amd64"
      sha256 "fcbb60afb797cf5870b3ae245349efbc86704f3af165b2f1580cf6848190ae50"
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
