class Pai < Formula
  desc "Dispatch and coordinate native coding agents and ACP sessions"
  homepage "https://github.com/phongndo/pai"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/pai/releases/download/v0.8.0/pai-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "7dc725a7c3656777eaf61d71d949cd81f0a247279c6e8d5bd7cc72ef5516c79d"
    end

    on_intel do
      url "https://github.com/phongndo/pai/releases/download/v0.8.0/pai-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "43a5e9512f1afb828b38a49fd190b70bd7e50d25bd8edb34f5b5bfea1618c76a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/pai/releases/download/v0.8.0/pai-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3762c160d4f27dfd57b67d73d79a08d952134514f6517ffcebfc50eada8e30be"
    end

    on_intel do
      url "https://github.com/phongndo/pai/releases/download/v0.8.0/pai-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "980f060c1f71d9ff4888ac52b2ae73c77e683a1b8280b182ca312289cdff1541"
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
