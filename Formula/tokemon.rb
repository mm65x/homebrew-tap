class Tokemon < Formula
  desc "Unified LLM token usage tracking across all providers"
  homepage "https://github.com/mm65x/tokemon"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mm65x/tokemon/releases/download/v0.8.0/tokemon-aarch64-apple-darwin.tar.gz"
      sha256 "71b29e676b2d16c22b99a97519f52a9a16cd17d364fcd39a1544ee222334ea04"
    end
    on_intel do
      url "https://github.com/mm65x/tokemon/releases/download/v0.8.0/tokemon-x86_64-apple-darwin.tar.gz"
      sha256 "375de75b7dee056cafe3b498fb3e3ff8991b4fed30deb9f2d0ccca379904217e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mm65x/tokemon/releases/download/v0.8.0/tokemon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "44ffb58cfa4fc25fc1df6539d0054108155a48d66456a088606e81dcdcb412df"
    end
    on_intel do
      url "https://github.com/mm65x/tokemon/releases/download/v0.8.0/tokemon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f66d4e6c7572f06cb6abc0a017113c47fb8ee63d32d09989d50af2045bc834cc"
    end
  end

  def install
    bin.install "tokemon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokemon --version")
  end
end
