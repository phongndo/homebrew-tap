class Yin < Formula
  desc "Review your coding agent's changes in the browser"
  homepage "https://github.com/phongndo/yin"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.4.0/yin-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "da62965510c29e06fb07ea2b20eb8e20c653ea5e96243e4386c7a899977a47c0"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.4.0/yin-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "eac82ed6329410de447dd9503357af61a8168fb917be054ad511ae25d573b1d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.4.0/yin-v0.4.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "96e7559531cddd835dc4a023dc14ce8a8758fa16cfa23651853a9c5225de9567"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.4.0/yin-v0.4.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c56838833e8b60d80f0a726ae79df2584b462d4d4a1aad71ed5251579176e2c9"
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
