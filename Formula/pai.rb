class Pai < Formula
  desc "Dispatch and coordinate native coding agents and ACP sessions"
  homepage "https://github.com/phongndo/pai"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/pai/releases/download/v0.6.0/pai-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "42181c4d5e4d0b37b3c3b5639c4d272b4bd379efebf661d17c218579415a1cea"
    end

    on_intel do
      url "https://github.com/phongndo/pai/releases/download/v0.6.0/pai-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "de6a1a1e9eab65afc35b203e13194a29c11ffd630c6da5df975e638d27a92791"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/pai/releases/download/v0.6.0/pai-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d6d81c8a5411a434bf509370fba178ec314d5bef4f263836ec2d0d41c8957a39"
    end

    on_intel do
      url "https://github.com/phongndo/pai/releases/download/v0.6.0/pai-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce96fbb8734badda816278a832c0838fa49171f0f32160ba9695590da2f1d2ec"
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
