class Headroom < Formula
  desc "Check whether this Mac can take one more heavy process without memory pressure"
  homepage "https://github.com/JawsomeJason/headroom"
  url "https://github.com/JawsomeJason/headroom/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "70ab763dc717cca889f5c864a6b0008ad960a16e8addde3c9fdedc61efd942a6"
  license "MIT"

  depends_on :macos

  def install
    bin.install "bin/headroom"
  end

  test do
    assert_match "headroom 0.1.0", shell_output("#{bin}/headroom --version")
  end
end
