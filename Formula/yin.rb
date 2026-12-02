class Yin < Formula
  desc "Review your coding agent's changes in the browser"
  homepage "https://github.com/phongndo/yin"
  version "0.5.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.5.7/yin-v0.5.7-aarch64-apple-darwin.tar.gz"
      sha256 "aeb11701fbb6908080acb3c0e4bb6f44fec0f1c914ff586ec7deb7f8065617c9"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.5.7/yin-v0.5.7-x86_64-apple-darwin.tar.gz"
      sha256 "cd0c339bd988f7b77b0fc18f6ecd10711a98a216096d8da15c3a06c6bc35e910"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.5.7/yin-v0.5.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "327cf48856a196dcf8a00b8f06fd504a6c999186db7829a2a782076fdbae4155"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.5.7/yin-v0.5.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "13d1cabeee9075d19c89a9f7aa3ef55535e5572d5caf4d305020e2cf5f261792"
    end
  end

  def install
    bin.install "yin"
  end

  def caveats
    <<~EOS
      Add /yin to your coding agents with:
        #{opt_bin}/yin install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/yin --version")
  end
end
