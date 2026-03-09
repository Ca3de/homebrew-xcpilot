class Xcpilot < Formula
  desc "Playwright for Xcode & TestFlight -- build, test, and drive iOS apps from AI"
  homepage "https://github.com/Ca3de/xcpilot"
  url "https://github.com/Ca3de/xcpilot/releases/download/v0.1.0/xcpilot-macos-universal.tar.gz"
  sha256 "PLACEHOLDER_SHA256"
  license "MIT"

  depends_on :macos
  depends_on macos: :sonoma # macOS 14+

  def install
    bin.install "xcpilot"
    bin.install "xcpilot-mcp"
  end

  def caveats
    <<~EOS
      XCPilot requires macOS Accessibility access to drive the iOS Simulator UI.
      Grant access in: System Settings > Privacy & Security > Accessibility

      To use as an MCP server with Claude Code:
        claude mcp add --transport stdio xcpilot -- xcpilot-mcp

      To use as an MCP server with Claude Desktop, add to claude_desktop_config.json:
        {
          "mcpServers": {
            "xcpilot": {
              "command": "#{opt_bin}/xcpilot-mcp"
            }
          }
        }
    EOS
  end

  test do
    assert_match "xcpilot", shell_output("#{bin}/xcpilot --version")
  end
end
