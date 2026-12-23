class Headroom < Formula
  desc "Check whether this machine has room for one more heavy process"
  homepage "https://github.com/JawsomeJason/headroom"
  url "https://github.com/JawsomeJason/headroom/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "49d03e1e9d6e0cd7a3d5824c917e95bbece18de569745e14fe123a35c01fe12c"
  license "MIT"
  head "https://github.com/JawsomeJason/headroom.git", branch: "main"

  def install
    if OS.mac?
      libexec.mkpath
      system ENV.cc, "-O2", "-o", libexec/"headroom-footprint", "libexec/headroom-footprint.c"
    end
    inreplace "bin/headroom", "@LIBEXEC@", libexec
    bin.install "bin/headroom"
    man1.install "man/headroom.1"
    pkgshare.install "schema/headroom.schema.json"
  end

  test do
    assert_match "headroom #{version}", shell_output("#{bin}/headroom --version")
    assert_match "Usage: headroom", shell_output("#{bin}/headroom --help")
    assert_match "unknown argument", shell_output("#{bin}/headroom --bogus 2>&1", 2)
    # exit 0 (ok) or 1 (no room) are both valid answers on a build machine
    output = shell_output("#{bin}/headroom --json; test $? -le 1")
    assert_match "\"schema_version\":1", output
    assert_match(/"ok":(true|false)/, output)
  end
end
