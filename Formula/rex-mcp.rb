class RexMcp < Formula
  desc "MCP server for the Rex terminal multiplexer"
  homepage "https://github.com/phongndo/rex-mcp"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.1.0/rex-mcp-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "d27ff4334aac19f59760edfedef377711de67843a3ce2325bf6635f0c3e4c75b"
    end

    on_intel do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.1.0/rex-mcp-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "296ead87dd3b12a27d4198098aa42b8a3a814365ecadca14161d853afae2dc54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.1.0/rex-mcp-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5cbc3503cbe57734d061d0a80967dfcec027c6ce076f0a52dad908676c61c90f"
    end

    on_intel do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.1.0/rex-mcp-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cf86d50e9e66855b0ef1e0d22668facc094c416dfcd00502464d7172105cc0da"
    end
  end

  def install
    bin.install "rex-mcp"
  end

  def caveats
    <<~EOS
      To add rex-mcp to the AI agents on this machine, run:
        rex-mcp setup
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rex-mcp --version")
  end
end
