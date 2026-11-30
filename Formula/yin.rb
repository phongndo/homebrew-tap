class Yin < Formula
  desc "Review your coding agent's changes in the browser"
  homepage "https://github.com/phongndo/yin"
  version "0.5.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.5.4/yin-v0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "ff406dbc530f5b68ba2c941345b624a8d85339bb8b55d206f230f966c174b3a9"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.5.4/yin-v0.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "029ad6697428429a78a27464c5b5e4e800f175ae768ed4e77641e3043dc2f699"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.5.4/yin-v0.5.4-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a0139cbd9fb47c01ac31c8c2a94db685a25269dca9372bc47e057dffb93a31a9"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.5.4/yin-v0.5.4-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c5cca676af379342e0fb66a542e22361eb173d8b1d919412310a12f551fc7973"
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
