class Kizu < Formula
  desc "Explicit, memory-safe systems programming language without LLVM or C"
  homepage "https://kizu-lang.github.io/"
  version "0.43.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kizu/releases/download/v0.43.1/kizu-v0.43.1-darwin-arm64.tar.gz"
      sha256 "6ba4e37edb0532da06e58a09ff7a0a1c47bd30196cd94cc4e2cec406e5e89b72"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kizu/releases/download/v0.43.1/kizu-v0.43.1-linux-amd64.tar.gz"
      sha256 "40b173db7ef53697997c31fe7cd266e3577cfa3e2db62bdeda95c5c3e0218ca3"
    end

    on_arm do
      url "https://github.com/kizu-lang/kizu/releases/download/v0.43.1/kizu-v0.43.1-linux-arm64.tar.gz"
      sha256 "6a59f74e2633e8a1269363c8ea52c67cfcbe6ef6f62e1006232066ae18273d74"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/kizu"
  end

  test do
    assert_match "kizu v0.43.1", shell_output("#{bin}/kizu version")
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
