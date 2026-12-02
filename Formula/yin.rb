class Yin < Formula
  desc "Review your coding agent's changes in the browser"
  homepage "https://github.com/phongndo/yin"
  version "0.5.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.5.5/yin-v0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "72e58ee61592fa8cfc4d92e2edd0aab9534122a713ed7c95c6a2fc6fc47af643"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.5.5/yin-v0.5.5-x86_64-apple-darwin.tar.gz"
      sha256 "f6ed5385de045cb37b3527e4ad69f555ca2dee5686d6c02bb656b81b8347a7ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.5.5/yin-v0.5.5-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a476e20b4d136789ec8eb7a44b708e34e44cf01cedc48d835a73a07d1b117ca8"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.5.5/yin-v0.5.5-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2a57b35525e286d358e7beae18c6dad60357f90fe0f4b9f07c817a3ed10f479b"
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
