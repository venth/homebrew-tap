class VpMcpBridge < Formula
  desc "Local MCP and loopback REST bridge for Visual Paradigm Desktop 18.1+"
  homepage "https://github.com/venth/vp-mcp-bridge"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.5.0/vp-mcp-bridge_0.5.0_darwin_arm64.tar.gz"
      sha256 "a81cfeefbf49a231275ec16ebb3e6f4854290e3da2ab070aa7209e37683d5028"
    end

    on_intel do
      url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.5.0/vp-mcp-bridge_0.5.0_darwin_amd64.tar.gz"
      sha256 "d039ddf3ef5cf5d85b6742649e2ca78feccdc71e64c6fcd84785169df74a4379"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.5.0/vp-mcp-bridge_0.5.0_linux_arm64.tar.gz"
      sha256 "218f4b9273cd7867ab809a2692abcb2ea23ea451cdc35d9bd84f5704b7cbabf6"
    end

    on_intel do
      url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.5.0/vp-mcp-bridge_0.5.0_linux_amd64.tar.gz"
      sha256 "f13f38b2c8e2e544a190d9b97d2461833202350efd3ea304a70484205d598358"
    end
  end

  resource "plugin" do
    url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.5.0/vp-mcp-bridge-plugin-0.5.0.tar.gz"
    sha256 "82d5aacafdf0eae97b5db66d24456d70208d864838b00d0df8d41ca06b4968d7"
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
