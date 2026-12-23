class Kizu < Formula
  desc "Explicit, memory-safe systems programming language without LLVM or C"
  homepage "https://kizu-lang.github.io/"
  version "0.46.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kizu/releases/download/v0.46.0/kizu-v0.46.0-darwin-arm64.tar.gz"
      sha256 "b893d6c0730651e9e6c7748f1e072d051e52e4e166e993218972fd620373566f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kizu/releases/download/v0.46.0/kizu-v0.46.0-linux-amd64.tar.gz"
      sha256 "62294639eed0337e67163ec5271c98fdd97aec45de0faa6fdd6a79a43a4a0b32"
    end

    on_arm do
      url "https://github.com/kizu-lang/kizu/releases/download/v0.46.0/kizu-v0.46.0-linux-arm64.tar.gz"
      sha256 "7e1c35f8a7e397184f16f509a37c3a96ee5ed688c65c7e87695f246d067a724f"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/kizu"
  end

  test do
    assert_match "kizu v0.46.0", shell_output("#{bin}/kizu version")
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
