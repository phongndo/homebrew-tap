class Ssg < Formula
  desc "Keyboard-driven window manager for macOS, scriptable from Lua"
  homepage "https://github.com/phongndo/ssg"
  url "https://github.com/phongndo/ssg/releases/download/v0.3.0/ssg-v0.3.0-macos-universal.tar.gz"
  version "0.3.0"
  sha256 "7b7a630908e44ef634673f1b073c0e911ba0073a4d3aa73ce81dc8df66f94357"
  license "MIT"

  depends_on macos: :sonoma

  def install
    prefix.install "bin", "libexec", "share", "THIRD_PARTY_LICENSES"
  end

  def caveats
    <<~EOS
      To run ssg now and at login:
        ssg service start
      After an upgrade, to move the running ssg to the new version:
        ssg service restart
      Before uninstalling:
        ssg service stop
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ssg --version")
    assert_match "bindings", shell_output("#{bin}/ssg check #{share}/ssg/init.lua")
    system "codesign", "--verify", "--strict", libexec/"ssg.app"
  end
end
