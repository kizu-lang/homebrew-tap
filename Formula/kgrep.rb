class Kgrep < Formula
  desc "Pure-Kizu ripgrep-compatible fast text searcher (0 unsafe, 0 C, 0 PCRE2)"
  homepage "https://github.com/kizu-lang/kgrep"
  version "0.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.4/kgrep-v0.2.4-darwin-arm64.tar.gz"
      sha256 "c63d1c7109bf090ae365291cab064d60e8e4e730e34ab035f365e26c215432bc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.4/kgrep-v0.2.4-linux-amd64.tar.gz"
      sha256 "086fe5443ebb3ada306e533950b5026cd5e2d642b7aa96e661967170b5c01e23"
    end

    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.2.4/kgrep-v0.2.4-linux-arm64.tar.gz"
      sha256 "1ac15e4636afe2a23924e06462e7df1442d77fc0c61d64ba567718afad6588d6"
    end
  end

  def install
    bin.install "kgrep"
  end

  test do
    (testpath/"sample.txt").write("hello kizu\n")
    assert_match "hello kizu", shell_output("#{bin}/kgrep kizu #{testpath}/sample.txt")
    assert_match "kgrep 0.2.4", shell_output("#{bin}/kgrep --version")
  end
end
