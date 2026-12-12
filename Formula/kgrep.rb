class Kgrep < Formula
  desc "Pure-Kizu ripgrep-compatible fast text searcher (0 unsafe, 0 C, 0 PCRE2)"
  homepage "https://github.com/kizu-lang/kgrep"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.1/kgrep-v0.2.1-darwin-arm64.tar.gz"
      sha256 "887970cf8a80625cfdbeef97389742d23abc47bf284a33890b6438976abd194e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.1/kgrep-v0.2.1-linux-amd64.tar.gz"
      sha256 "0659b94ba3ed77ce20faa331534e860e41d3b2f1015b7f4f0a27859b64a7ccfe"
    end

    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.1/kgrep-v0.2.1-linux-arm64.tar.gz"
      sha256 "9400f6b61e6bca36e16c872ecdbe4d86aba4dcfac08fd73fe802911604fce80e"
    end
  end

  def install
    bin.install "kgrep"
  end

  test do
    (testpath/"sample.txt").write("hello kizu\n")
    assert_match "hello kizu", shell_output("#{bin}/kgrep kizu #{testpath}/sample.txt")
    assert_match "kgrep 0.2.1", shell_output("#{bin}/kgrep --version")
  end
end
