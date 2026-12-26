class VpMcpBridge < Formula
  desc "Local MCP and loopback REST bridge for Visual Paradigm Desktop 18.1+"
  homepage "https://github.com/venth/vp-mcp-bridge"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.4.1/vp-mcp-bridge_0.4.1_darwin_arm64.tar.gz"
      sha256 "ec3b594cfef772757b6b0ab781a23c40bfcd332cc04eb6abe0c6bceee416f4e0"
    end

    on_intel do
      url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.4.1/vp-mcp-bridge_0.4.1_darwin_amd64.tar.gz"
      sha256 "648659d1a4637def199fa673fab821435cfafae3d19eb7f14b997d4d6539d436"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.4.1/vp-mcp-bridge_0.4.1_linux_arm64.tar.gz"
      sha256 "053ff470a73ae749f1377a0400d0869c4c248bfaef1a14d0022c3142cb90dbdb"
    end

    on_intel do
      url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.4.1/vp-mcp-bridge_0.4.1_linux_amd64.tar.gz"
      sha256 "cdc28caaea0a18b1def42df915468dc59b8b84ab64ba1abd1d7b562962dfafa5"
    end
  end

  resource "plugin" do
    url "https://github.com/venth/vp-mcp-bridge/releases/download/v0.4.1/vp-mcp-bridge-plugin-0.4.1.tar.gz"
    sha256 "da19cd94982ed661f09e3287d528aca131efa0fb50d3c004b09faf38871f67bd"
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
