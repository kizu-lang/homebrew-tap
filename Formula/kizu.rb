class Kizu < Formula
  desc "Explicit, memory-safe systems programming language without LLVM or C"
  homepage "https://kizu-lang.github.io/"
  version "0.45.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kizu/releases/download/v0.45.0/kizu-v0.45.0-darwin-arm64.tar.gz"
      sha256 "51bcf4863ab9d1675e86dc0e6e13e87b17a8d7aabf618085f0c09c5eff097555"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kizu/releases/download/v0.45.0/kizu-v0.45.0-linux-amd64.tar.gz"
      sha256 "e77d93fac0d68045a48b2a6b067bf30905f630324b956d3e865d812997572e86"
    end

    on_arm do
      url "https://github.com/kizu-lang/kizu/releases/download/v0.45.0/kizu-v0.45.0-linux-arm64.tar.gz"
      sha256 "4369c20c206243d14f1fc968d2c49cdcf0ac36547a508f5507176e6e1ade99de"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/kizu"
  end

  test do
    assert_match "kizu v0.45.0", shell_output("#{bin}/kizu version")
    (testpath/"hello.kizu").write <<~EOS
      import std::io;

      fn main() -> io::Error!void {
          var out = io::stdout_writer();
          let stream = io::blocking();
          try out.write_line(stream, "hello from kizu");
          try out.flush(stream);
          return;
      }
    EOS
    assert_match "hello from kizu", shell_output("#{bin}/kizu run #{testpath}/hello.kizu")
  end
end
