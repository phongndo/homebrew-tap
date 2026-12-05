class RexMcp < Formula
  desc "MCP server for the Rex terminal multiplexer"
  homepage "https://github.com/phongndo/rex-mcp"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.6.0/rex-mcp-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "8ffab018e4afd4d7830cead2b32840e572c35e8ed10ac33d0c42fa75285ba001"
    end

    on_intel do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.6.0/rex-mcp-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "b7cb61028c0d258bada8c4ad14478be29630a29b2dc1a30bdfc56dfec4fd66e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.6.0/rex-mcp-v0.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e40ebc23ad9408cecf0cc8307a9300ee677cf8c0f44bc60f90c97354681845a0"
    end

    on_intel do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.6.0/rex-mcp-v0.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "233a64b11bdfb7b4a9c1318f4c4937c3fe0cfc02728af3f98d6a261d593be839"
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
