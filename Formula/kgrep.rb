class Kgrep < Formula
  desc "Pure-Kizu ripgrep-compatible fast text searcher (0 unsafe, 0 C, 0 PCRE2)"
  homepage "https://github.com/kizu-lang/kgrep"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.1.1/kgrep-v0.1.1-darwin-arm64.tar.gz"
      sha256 "f95cf34d2ec78539134cfc4dd8b3e6dc95ba2f1e1d209f48f8a569471c6dea1a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.1.1/kgrep-v0.1.1-linux-amd64.tar.gz"
      sha256 "5bd1325c8bf3e404abbf599d495d37dafeb9f1a777b755e07e1a366ec3481bfb"
    end

    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.1.1/kgrep-v0.1.1-linux-arm64.tar.gz"
      sha256 "36b07907ae70a6bb212e6d4c850481460d1e31d3929f363749cb57c3d8bf9493"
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
