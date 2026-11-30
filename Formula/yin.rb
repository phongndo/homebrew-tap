class Yin < Formula
  desc "Review your coding agent's changes in the browser"
  homepage "https://github.com/phongndo/yin"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.5.0/yin-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "ac041451d4bc710cb540ea8d862d381c5f40271abab64e7e7e618d7ae79e71d5"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.5.0/yin-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "b732429fa98c4692e54b074c1c514c90dbe15b6b211c94509b249131fc27dcb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.5.0/yin-v0.5.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d46a376f35144217e664170c7714ebead5b7c85788bdcedd9991d3508631ddab"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.5.0/yin-v0.5.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cc68d0dfcd036320e34d6825eccad311378450ceaef4d7e69d286ebb1097f9e1"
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
