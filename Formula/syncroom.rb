class Syncroom < Formula
  desc "Synchronised multi-room audio for Spotify across AirPlay 2, Chromecast and local output"
  homepage "https://github.com/tobynwuba/syncroom"
  url "https://github.com/tobynwuba/syncroom/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "5f98304bfee1c33c851d63a39e7f76afdfdd9b41eb3e30429faba793d489a8dd"
  license "MIT"

  depends_on "tobynwuba/tap/syncroom-owntone"
  depends_on "ffmpeg"
  depends_on "node"
  depends_on "pulseaudio"
  depends_on :macos

  def install
    system "make", "-C", "macos"

    libexec.install "install.sh", "uninstall.sh", "ui", "macos", "templates", "patches", "calibration"
    (libexec/"helpers").install Dir["macos/build/*"]
    bin.install "bin/syncroom"
    doc.install "README.md" if File.exist?("README.md")
    (libexec/"VERSION").write(version.to_s)
  end

  def caveats
    <<~EOS
      Finish the one-time setup (BlackHole, Spotify Soloist pairing, config and
      LaunchAgents) with:
        syncroom setup

      After brew upgrade, run "syncroom setup" again. Your config is kept.
      Remove services and installed files with:
        syncroom uninstall
    EOS
  end

  test do
    assert_match "syncroom setup", shell_output("#{bin}/syncroom --help")
  end
end
