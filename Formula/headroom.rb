class Headroom < Formula
  desc "Check whether this Mac can take one more heavy process without memory pressure"
  homepage "https://github.com/JawsomeJason/headroom"
  url "https://github.com/JawsomeJason/headroom/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "d5242dc651e500e5b453d92530ea70ca06351239f72db98d874b1660f34bd529"
  license "MIT"

  depends_on :macos

  def install
    bin.install "bin/headroom"
  end

  test do
    assert_match "headroom 0.1.1", shell_output("#{bin}/headroom --version")
  end
end
