class Kgrep < Formula
  desc "Pure-Kizu ripgrep-compatible fast text searcher (0 unsafe, 0 C, 0 PCRE2)"
  homepage "https://github.com/kizu-lang/kgrep"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.1.0/kgrep-v0.1.0-darwin-arm64.tar.gz"
      sha256 "b341958eef461cfb8805522f3ce1cd5bbc9333cfcf8da496168767c8dea65c37"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.1.0/kgrep-v0.1.0-linux-amd64.tar.gz"
      sha256 "7c934163cd6b2cddfb22fb7a25caad49c06a4c8f3e69724d13d4070ec8d5ad09"
    end

    on_arm do
      url "https://github.com/kizu-lang/kgrep/releases/download/v0.1.0/kgrep-v0.1.0-linux-arm64.tar.gz"
      sha256 "735449c181a5f951a35bfc4183f19666121b4e4203c49394672e57e455bd01bf"
    end
  end

  def install
    bin.install "kgrep"
  end

  test do
    (testpath/"sample.txt").write("hello kizu\n")
    assert_match "hello kizu", shell_output("#{bin}/kgrep kizu #{testpath}/sample.txt")
    assert_match "kgrep 0.1.0", shell_output("#{bin}/kgrep --version")
  end
end
