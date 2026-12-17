class Kgrep < Formula
  desc "Pure-Kizu ripgrep-compatible fast text searcher (0 unsafe, 0 C, 0 PCRE2)"
  homepage "https://github.com/kizu-lang/kgrep"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.5/kgrep-v0.2.5-darwin-arm64.tar.gz"
      sha256 "dd2d7fa946b41ad2dce571f8e29b923d339d0667a5aca204482b7f1c63f0053a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.5/kgrep-v0.2.5-linux-amd64.tar.gz"
      sha256 "525be4e0ebffac95655f1dcaed275fa5054123e949e02b19e8f13f36ebca3196"
    end

    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.5/kgrep-v0.2.5-linux-arm64.tar.gz"
      sha256 "6e27e64b61269ac9276b2ff25dd43656a48a2d8b9c7da1e3303c814b4d79ae9b"
    end
  end

  def install
    bin.install "kgrep"
  end

  test do
    (testpath/"sample.txt").write("hello kizu\n")
    assert_match "hello kizu", shell_output("#{bin}/kgrep kizu #{testpath}/sample.txt")
    assert_match "kgrep 0.2.5", shell_output("#{bin}/kgrep --version")
  end
end
