class Ikesu < Formula
  desc "Terminal workspace manager for coding agents"
  homepage "https://github.com/kazuph/ikesu"
  version "0.4.283"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.283/ikesu-darwin-arm64"
      sha256 "43c05c92b3b12f4a5d549d1790b7a38d9a6560af27efcb1203398f7919169144"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.283/ikesu-darwin-amd64"
      sha256 "39c66d8db236b6b08a4a67326c701c8dc89881a66080f2cf4d75e00bf4fbb624"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.283/ikesu-linux-arm64"
      sha256 "e8b101122de679731e28738ed83ac66e51face7a370fc8667c2c4d5638e4f291"
    end
    on_intel do
      url "https://github.com/kazuph/ikesu/releases/download/ikesu-v0.4.283/ikesu-linux-amd64"
      sha256 "6eecf94fb16c4dfd8b066fb380faa81e1128606fab7c74d7d31821d253ce5b84"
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
