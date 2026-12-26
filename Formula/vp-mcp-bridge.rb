class VpMcpBridge < Formula
  desc "Local MCP and loopback REST bridge for Visual Paradigm Desktop 18.1+"
  homepage "https://github.com/venth/vp-mcp-bridge"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.4.0/vp-mcp-bridge_0.4.0_darwin_arm64.tar.gz"
      sha256 "41f2a47023808fe613a7ac5945157816325bca5d929695c89a95b58ca5cdccb1"
    end

    on_intel do
      url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.4.0/vp-mcp-bridge_0.4.0_darwin_amd64.tar.gz"
      sha256 "272dd74da6d053d75c3faa2f835bb87c2b79b67c9b6547cdacb059297e4c8137"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.4.0/vp-mcp-bridge_0.4.0_linux_arm64.tar.gz"
      sha256 "42056052d8a75ba7403cfaa2b69dac6f81383c56d1ef319a431482b04105d150"
    end

    on_intel do
      url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.4.0/vp-mcp-bridge_0.4.0_linux_amd64.tar.gz"
      sha256 "208a00ca34abe1e4883fbc15e2c3a7cf33ba1474eb40bc28d8436c7417f06a5f"
    end
  end

  resource "plugin" do
    url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.4.0/vp-mcp-bridge-plugin-0.4.0.tar.gz"
    sha256 "4818eb35a43edbb7b8ac43cc81a9ea843f7d895c97feb93a6ddef6cbc06bc88c"
  end

  def install
    bin.install "vp-mcp-bridge"
    bin.install_symlink "vp-mcp-bridge" => "vp-mcp"

    resource("plugin").stage do
      pkgshare.install "plugin.xml", "vp-mcp-bridge.jar", "compatibility.json"
    end
  end

  def caveats
    <<~EOS
      To install or upgrade the Visual Paradigm plugin (requires Visual Paradigm 18.1+):
        vp-mcp-bridge install-plugin

      Then restart Visual Paradigm Desktop if it is running, and verify your setup:
        vp-mcp-bridge doctor
    EOS
  end

  test do
    assert_match "vp-mcp-bridge #{version}", shell_output("#{bin}/vp-mcp-bridge --version")
  end
end
