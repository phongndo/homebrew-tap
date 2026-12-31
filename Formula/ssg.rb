class Ssg < Formula
  desc "Keyboard-driven window manager for macOS, scriptable from Lua"
  homepage "https://github.com/phongndo/ssg"
  url "https://github.com/phongndo/ssg/releases/download/v0.2.1/ssg-v0.2.1-macos-universal.tar.gz"
  version "0.2.1"
  sha256 "513020109f277cbee8c188f8a3cce5c84025d828307b6259c91c6635a09ecf1f"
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
