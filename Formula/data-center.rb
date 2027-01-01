class DataCenter < Formula
  desc "基于 Go + Vue 3/Vuetify 的一体化数据中心管理面板，集成 FRP、OpenVPN、Proxmox VE、邮箱 / Outlook、快速登录与权限管理，单一二进制部署，支持系统服务与在线更新。"
  homepage "https://github.com/schlibra/data-center"
  license "GPL-3.0"
  version "1.0.11"
  
  sha256_darwin_amd64 = "938f0ef0a2aff40459a6ad35ed5c89f0ed6816f2b7219cfde02d347e4fb51bbb"
  sha256_darwin_arm64 = "96b65bdc054f306549f0937b99c46732fad20e2e29492bcaacb98030eeab9a37"
  sha256_linux_386 = "039559c1f768983288992d6f69916c1789882c4580c42dfaf8476b14bbfde8c7"
  sha256_linux_amd64 = "214a83ec23a1933fea19b4a897ed6353709f62e889a33c5b4c2ca9dcd04fe06e"
  sha256_linux_arm = "b81305e69a8676d21e9883bb7d1503fe7dccf3c5cf67ffa60828af2fb98a0a7f"
  sha256_linux_arm64 = "b82db63314c9e382ee10f67ea4e464e56cbb1d809db5ea4f0fc4c15c1818f7bf"
  
  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/schlibra/data-center/releases/download/v#{version}/data-center-darwin-amd64"
      sha256 sha256_darwin_amd64
      def filename
        "data-center-darwin-amd64"
      end
    else
      url "https://github.com/schlibra/data-center/releases/download/v#{version}/data-center-darwin-arm64"
      sha256 sha256_darwin_arm64
      def filename
        "data-center-darwin-arm64"
      end
    end
  end
  
  on_linux do
    if Hardware::CPU.intel?
      if Hardware::CPU.is_32_bit?
        url "https://github.com/schlibra/data-center/releases/download/v#{version}/data-center-linux-386"
        sha256 sha256_linux_386
        def filename
          "data-center-linux-386"
        end
      else
        url "https://github.com/schlibra/data-center/releases/download/v#{version}/data-center-linux-amd64"
        sha256 sha256_linux_amd64
        def filename
          "data-center-linux-amd64"
        end
      end
    else
      if Hardware::CPU.is_32_bit?
        url "https://github.com/schlibra/data-center/releases/download/v#{version}/data-center-linux-arm"
        sha256 sha256_linux_arm
        def filename
          "data-center-linux-arm"
        end
      else
        url "https://github.com/schlibra/data-center/releases/download/v#{version}/data-center-linux-arm64"
        sha256 sha256_linux_arm64
        def filename
          "data-center-linux-arm64"
        end
      end
    end
  end

  def install
    bin.install filename => "data-center"
  end
  
  test do
    system "false"
  end
end
