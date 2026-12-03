class Yin < Formula
  desc "Review your coding agent's changes in the browser"
  homepage "https://github.com/phongndo/yin"
  version "0.5.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.5.8/yin-v0.5.8-aarch64-apple-darwin.tar.gz"
      sha256 "751d6bb82a69bf1b72b48fe1ad1003c8e9e4187bbeff30f7810f95042b3d8bc8"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.5.8/yin-v0.5.8-x86_64-apple-darwin.tar.gz"
      sha256 "6838c80a0f160f9e58761117d0b04edb8db8f12b8ab1af11c256dcd8d49a6494"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/phongndo/yin/releases/download/v0.5.8/yin-v0.5.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3fc39d3ebca692e3b71c3182d55d592f26f7936c64c45c95ec93e7c19cbe8077"
    end
    on_intel do
      url "https://github.com/phongndo/yin/releases/download/v0.5.8/yin-v0.5.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "51ef7e9dfe79c6bb1cbcc32aff15db88665edc22e6fedbc8d5c9322b4e7054c2"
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
