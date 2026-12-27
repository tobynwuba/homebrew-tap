class SyncroomOwntone < Formula
  desc "OwnTone media server with the SyncRoom PulseAudio fixes and latency servo"
  homepage "https://github.com/tobynwuba/syncroom"
  # OwnTone 29.4 plus the NULL-stream flush fix and the latency servo, from the
  # syncroom-29.4.1 tag on Toby's fork.
  url "https://github.com/tobynwuba/owntone-server/archive/refs/tags/syncroom-29.4.1.tar.gz"
  version "29.4.1"
  sha256 "c5aeb3633f63abe150e7488700b3c4ecdecd270cfadac46a32bd891d980a2193"
  license "GPL-2.0-or-later"

  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "bison" => :build
  depends_on "flex" => :build
  depends_on "gettext" => :build
  depends_on "gperf" => :build
  depends_on "libtool" => :build
  depends_on "pkgconf" => :build

  depends_on "confuse"
  depends_on "ffmpeg"
  depends_on "gnutls"
  depends_on "json-c"
  depends_on "libevent"
  depends_on "libgcrypt"
  depends_on "libplist"
  depends_on "libsodium"
  depends_on "libunistring"
  depends_on "libwebsockets"
  depends_on "protobuf-c"
  depends_on "pulseaudio"
  depends_on "sqlite"

  # libinotify-kqueue is not in Homebrew. Pin the commit install.sh clones.
  resource "libinotify-kqueue" do
    url "https://github.com/libinotify-kqueue/libinotify-kqueue/archive/cc614f659a6a8ca3529328fe278bfc303c35cd5c.tar.gz"
    sha256 "98fdacb3914575ba74973bc65a46b545bb5c6173e3a8530448cfcfb4d3156d67"
  end

  def install
    resource("libinotify-kqueue").stage do
      system "autoreconf", "-fvi"
      system "./configure", "--prefix=#{libexec}/inotify", "--disable-silent-rules"
      system "make", "install"
    end

    # Use Homebrew's bison and flex rather than the macOS versions.
    ENV.prepend_path "PATH", Formula["bison"].opt_bin
    ENV.prepend_path "PATH", Formula["flex"].opt_bin
    ENV["YACC"] = Formula["bison"].opt_bin/"bison"
    ENV["LEX"] = Formula["flex"].opt_bin/"flex"

    ENV.append "CPPFLAGS", "-I#{libexec}/inotify/include"
    ENV.append "LDFLAGS", "-L#{libexec}/inotify/lib"
    ENV.append_path "PKG_CONFIG_PATH", libexec/"inotify/lib/pkgconfig"

    system "autoreconf", "-fi"
    system "./configure", "--prefix=#{prefix}",
                          "--sysconfdir=#{etc}/owntone",
                          "--localstatedir=#{var}",
                          "--enable-chromecast",
                          "--with-pulseaudio"
    system "make", "install"

    # Leave libinotify in libexec/inotify/lib: the owntone binary records that
    # absolute path, so moving the library would stop it from loading.
    # "syncroom setup" copies both the binary and this library into the
    # SyncRoom prefix and points the copy at the copied library.
  end

  def caveats
    <<~EOS
      This is the patched OwnTone used by SyncRoom. "syncroom setup" copies it
      into your SyncRoom prefix (default ~/audio/owntone).
    EOS
  end

  test do
    assert_match "owntone", shell_output("#{sbin}/owntone -v 2>&1", 0)
  end
end
