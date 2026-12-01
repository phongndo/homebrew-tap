class RexMcp < Formula
  desc "MCP server for the Rex terminal multiplexer"
  homepage "https://github.com/phongndo/rex-mcp"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.3.0/rex-mcp-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "87d218526a339b4006d133b9cf27abbc97cc66000d655ae5778f5ad6aaa60a1d"
    end

    on_intel do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.3.0/rex-mcp-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "45770746fdf3ad60f4b9922ac8d0f36818e17c8922fbcfbfae265ddf54cac0f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.3.0/rex-mcp-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "63143727b85dffd199225caffadca54a362918e79d289b61778c3b38fba1f86c"
    end

    on_intel do
      url "https://github.com/phongndo/rex-mcp/releases/download/v0.3.0/rex-mcp-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "007da8a236448700c4671fc42bc7cdbfb3536f81a733500c5765f62acde80f65"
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
