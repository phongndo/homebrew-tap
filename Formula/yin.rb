class Yin < Formula
  desc "Review your coding agent's changes in the browser"
  homepage "https://github.com/phongndo/yin"
  version "0.5.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.5.3/yin-v0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "089044b73cccc9f5eea1a105826200b5dbf51722c34fa7f4a1dc265d9bbf5ef5"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.5.3/yin-v0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "6cbe02d8507a4411ee444295f73ab89e16ef553525fb51a9daf89f9b62366170"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.5.3/yin-v0.5.3-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fd914b5a2a7867ff49f32aa67715ae5f69171f8b085998dde0779d112529fe4a"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.5.3/yin-v0.5.3-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9de043f07784a55e9e9c81312308a5c770d7bd5ec6f7339cb2e5764d9c96e61c"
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
