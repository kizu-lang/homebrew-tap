class Kgrep < Formula
  desc "Pure-Kizu ripgrep-compatible fast text searcher (0 unsafe, 0 C, 0 PCRE2)"
  homepage "https://github.com/kizu-lang/kgrep"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.0/kgrep-v0.2.0-darwin-arm64.tar.gz"
      sha256 "b20e1421a9d05869eaee05cb8b371210713fe460ee29606629fdb82d5daaa4d2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.0/kgrep-v0.2.0-linux-amd64.tar.gz"
      sha256 "e76148819c4a8f4a8db32e3f1de0ff93c4ad831096d67be9c160caba93937ae6"
    end

    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.0/kgrep-v0.2.0-linux-arm64.tar.gz"
      sha256 "8f990e5d1dfba03ea2f0815e99694b129b2709d6d0e2c51ba00114dc06368e2e"
    end
  end

  def install
    bin.install "kgrep"
  end

  test do
    (testpath/"sample.txt").write("hello kizu\n")
    assert_match "hello kizu", shell_output("#{bin}/kgrep kizu #{testpath}/sample.txt")
    assert_match "kgrep 0.1.1", shell_output("#{bin}/kgrep --version")
  end
end
