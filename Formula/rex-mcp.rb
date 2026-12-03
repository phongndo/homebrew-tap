class RexMcp < Formula
  desc "MCP server for the Rex terminal multiplexer"
  homepage "https://github.com/phongndo/rex-mcp"
  version "0.3.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.3.3/rex-mcp-v0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "6ab21ca1571b84446301f7a9aa88d22dcc7a075eca1f2511f648bf71d06a0883"
    end

    on_intel do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.3.3/rex-mcp-v0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "434951f32ab0c30e188e8c9601426adf4b62b236f839a87cca2dd5a0912c0f8d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.3.3/rex-mcp-v0.3.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "83e835584b57c9e3b34555cd3507d31cd8e06e1998504aaf41ce47495fe20fff"
    end

    on_intel do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.3.3/rex-mcp-v0.3.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ed380e5ccf090d24ebfdea1bb13dc5d04e7b08c1044e78be8f67b200ee2daa15"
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
