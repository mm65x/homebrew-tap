class Tokemon < Formula
  desc "Unified LLM token usage tracking across all providers"
  homepage "https://github.com/mm65x/tokemon"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mm65x/tokemon/releases/download/v0.10.0/tokemon-aarch64-apple-darwin.tar.gz"
      sha256 "6b3beabf6853b6e5522de3a37219209940952b0b6f96c655321a325be4a9cd05"
    end
    on_intel do
      url "https://github.com/mm65x/tokemon/releases/download/v0.10.0/tokemon-x86_64-apple-darwin.tar.gz"
      sha256 "bf3b5bd8f5c4301af81e10e0522c69b2197e97395418f106e5936bb38b733900"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mm65x/tokemon/releases/download/v0.10.0/tokemon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "69c01106b2a17c0ba58ec3884fe5570dcd767a33ff5521e78b23b913dba707cc"
    end
    on_intel do
      url "https://github.com/mm65x/tokemon/releases/download/v0.10.0/tokemon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ca24bfd9c03ab74faa46e4cac1bb288f16a8b8dcaeab619a96e2bc1db364efc"
    end
  end

  def install
    bin.install "tokemon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokemon --version")
  end
end
