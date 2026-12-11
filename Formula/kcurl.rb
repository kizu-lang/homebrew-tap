class Kcurl < Formula
  desc "Pure-Kizu HTTP/1.1, HTTP/2 & HTTP/3 (QUIC) client with post-quantum TLS 1.3"
  homepage "https://github.com/kizu-lang/kcurl"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kizu-lang/kcurl/releases/download/v0.1.0/kcurl-v0.1.0-darwin-arm64.tar.gz"
      sha256 "86c2ec25a74b76560da905c1ba7f955737a47e399afd7bfb4f2227440f6cba95"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/kizu-lang/kcurl/releases/download/v0.1.0/kcurl-v0.1.0-linux-amd64.tar.gz"
      sha256 "dd5663a70ae5bdc272acdfa08ceb06f315cc23d419123b55345948251edad758"
    end

    on_arm do
      url "https://github.com/kizu-lang/kcurl/releases/download/v0.1.0/kcurl-v0.1.0-linux-arm64.tar.gz"
      sha256 "4159f30635c641d266f20d5953995dd844a7328f4bf183100d67f70ab9c46179"
    end
  end

  def install
    bin.install "kcurl"
  end

  test do
    assert_match "kcurl 0.1.0", shell_output("#{bin}/kcurl --version")
  end
end
