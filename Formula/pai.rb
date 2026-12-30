class Pai < Formula
  desc "Dispatch and coordinate native coding agents and ACP sessions"
  homepage "https://github.com/phongndo/pai"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/pai/releases/download/v0.8.1/pai-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "e6c528c3e1ad9d8929a131827d6b4710638f9094b2b958a4e099d7994581ba79"
    end

    on_intel do
      url "https://github.com/phongndo/pai/releases/download/v0.8.1/pai-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "7f6683f4dba584cbf7feb58cd2c2ebe947258c69f015364d05010305e311686b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/pai/releases/download/v0.8.1/pai-v0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef08704b4015fe2e557cb923f70fd508508f0112c95670a859b37f12374f6d31"
    end

    on_intel do
      url "https://github.com/phongndo/pai/releases/download/v0.8.1/pai-v0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e2d9e12a86e9ab6bfc9dd940b6a7d5aada98aa54099892ceef66a4c8e6d6b1c2"
    end
  end

  def install
    bin.install "pai"
    (share/"pai").install "skills"
  end

  def caveats
    <<~EOS
      To choose which coding agents get the Pai skill and integrations, run:
        pai install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pai --version")
    assert_match "codex", shell_output("#{bin}/pai install skill --list")
  end
end
