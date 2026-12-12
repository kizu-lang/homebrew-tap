class Kgrep < Formula
  desc "Pure-Kizu ripgrep-compatible fast text searcher (0 unsafe, 0 C, 0 PCRE2)"
  homepage "https://github.com/kizu-lang/kgrep"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.2/kgrep-v0.2.2-darwin-arm64.tar.gz"
      sha256 "0126baf835f5a03826c543670cf19e09dd37feeff1f8e310bde53bd5a486a991"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.2/kgrep-v0.2.2-linux-amd64.tar.gz"
      sha256 "492c9ad14846c013c7633c752ef0cb7ded32cd2ab5bafa3b6006a2eddbd56b8a"
    end

    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.2/kgrep-v0.2.2-linux-arm64.tar.gz"
      sha256 "c1ea075658def2c5f13e17660f6b345e5c1e6e42953595067565f2d844fef406"
    end
  end

  def install
    bin.install "kgrep"
  end

  test do
    (testpath/"sample.txt").write("hello kizu\n")
    assert_match "hello kizu", shell_output("#{bin}/kgrep kizu #{testpath}/sample.txt")
    assert_match "kgrep 0.2.2", shell_output("#{bin}/kgrep --version")
  end
end
