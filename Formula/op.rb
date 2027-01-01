class Op < Formula
  desc "OpenList cli tool"
  homepage "https://github.com/schlibra/op-cli"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/schlibra/op-cli/releases/download/v1.0.4/op-cli-darwin-amd64"
      sha256 "da7878cde2f30041fdefe1810dcc2f0d829101d201abfcc08ca8dd13f99f0080"
    else
      url "https://github.com/schlibra/op-cli/releases/download/v1.0.4/op-cli-darwin-arm64"
      sha256 "1771001c42ca00af66d942031b0cf394f2e0373811147a305552b3242b82dfa9"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_32_bit?
        url "https://github.com/schlibra/op-cli/releases/download/v1.0.4/op-cli-linux-386"
        sha256 "8a72ca3b8fb59354fb69e4a312aec761960f46457419f4c8b08764749a68a64c"
      else
        url "https://github.com/schlibra/op-cli/releases/download/v1.0.4/op-cli-linux-amd64"
        sha256 "d1faaa77f18e1058da8a7cea6a1f2ef1d3d86d455dcf828e91640cf4e177a275"
      end
    elsif Hardware::CPU.is_32_bit?
      url "https://github.com/schlibra/op-cli/releases/download/v1.0.4/op-cli-linux-arm"
      sha256 "3f999bd86d99256d30722b50018ac1a249511ed3415428996e348e9bb933c158"
    else
      url "https://github.com/schlibra/op-cli/releases/download/v1.0.4/op-cli-linux-arm64"
      sha256 "1878dd0643f35ac68a2d45a7f0c323aefd247e133ac9406e2f4728797ef516ea"
    end
  end

  def install
    bin.install Dir["op-cli-*"].first => "op"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/op-cli version")
  end
end
