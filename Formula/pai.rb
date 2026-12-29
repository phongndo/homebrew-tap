class Pai < Formula
  desc "Dispatch and coordinate native coding agents and ACP sessions"
  homepage "https://github.com/phongndo/pai"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/pai/releases/download/v0.7.0/pai-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "f3ada9baea0d728c2cba2e7e8b3f125863e362138e13f2ce7cb80b0a0b929b5a"
    end

    on_intel do
      url "https://github.com/phongndo/pai/releases/download/v0.7.0/pai-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "c7da45596ad0e58c7408759ca569eb0f44406193415b2a16018d23025bf672cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/pai/releases/download/v0.7.0/pai-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "88232d8d337c5ee91319eb9895844e7858f7e42e291e2779637c36dcb73c3de3"
    end

    on_intel do
      url "https://github.com/phongndo/pai/releases/download/v0.7.0/pai-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8138e79c1df7cf6014d66722214802b7ce4b4f7034d77e41d824b67a9cb6dbd"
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
