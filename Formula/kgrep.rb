class Kgrep < Formula
  desc "Pure-Kizu ripgrep-compatible fast text searcher (0 unsafe, 0 C, 0 PCRE2)"
  homepage "https://github.com/kizu-lang/kgrep"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.3/kgrep-v0.2.3-darwin-arm64.tar.gz"
      sha256 "87b0f586a17b82e6e84055ebb3e94ba5229b9ff3566b38cfec3ef5a1da087c5c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.3/kgrep-v0.2.3-linux-amd64.tar.gz"
      sha256 "7b201d824271adbe6d4bb32c76956ae1cc6043cf75bef6ce218b3af894b3ad49"
    end

    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.3/kgrep-v0.2.3-linux-arm64.tar.gz"
      sha256 "476e578a125cde95400623b25c4447134a75e4267fd738a1664a730876a8ad4f"
    end
  end

  def install
    bin.install "kgrep"
  end

  test do
    (testpath/"sample.txt").write("hello kizu\n")
    assert_match "hello kizu", shell_output("#{bin}/kgrep kizu #{testpath}/sample.txt")
    assert_match "kgrep 0.2.3", shell_output("#{bin}/kgrep --version")
  end
end
