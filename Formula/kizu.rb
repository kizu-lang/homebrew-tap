class Kizu < Formula
  desc "Explicit, memory-safe systems programming language without LLVM or C"
  homepage "https://kizu-lang.github.io/"
  version "0.44.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kizu/releases/download/v0.44.0/kizu-v0.44.0-darwin-arm64.tar.gz"
      sha256 "b65a96f5818c232dbe06c538fe404a3d015a34f1c7e073d0b557fffbb13504fc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kizu/releases/download/v0.44.0/kizu-v0.44.0-linux-amd64.tar.gz"
      sha256 "903bb9969c9aa2432e865a0c3457861e49b2a5f912d8475a42dc442cffc26ced"
    end

    on_arm do
      url "https://github.com/kizu-lang/kizu/releases/download/v0.44.0/kizu-v0.44.0-linux-arm64.tar.gz"
      sha256 "14a80d635bfa5e139ff4e950c87037a9d94554169121232f4f0a91f88a070cb2"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"bin/kizu"
  end

  test do
    assert_match "kizu v0.44.0", shell_output("#{bin}/kizu version")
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
