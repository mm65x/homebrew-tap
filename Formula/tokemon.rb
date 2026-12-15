class Tokemon < Formula
  desc "Unified LLM token usage tracking across all providers"
  homepage "https://github.com/mm65x/tokemon"
  version "0.8.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mm65x/tokemon/releases/download/v0.8.1/tokemon-aarch64-apple-darwin.tar.gz"
      sha256 "604d93aafb386c70718613f8f41254f596c4d9982079467dfd914905e35fb629"
    end
    on_intel do
      url "https://github.com/mm65x/tokemon/releases/download/v0.8.1/tokemon-x86_64-apple-darwin.tar.gz"
      sha256 "6f05ea0df596303224b13ab58cf7621a4ceb4937a787c8f2a25aa03177d7aadf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mm65x/tokemon/releases/download/v0.8.1/tokemon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "10a6873fd29c0f25f393082d9f72fc3b2913512af4b6ce8b5eb96921d47ac167"
    end
    on_intel do
      url "https://github.com/mm65x/tokemon/releases/download/v0.8.1/tokemon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2b5fb46711f490f6468d57065d9432588a8fbb28ea267d558b57b8c1f49285a"
    end
  end

  def install
    bin.install "tokemon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokemon --version")
  end
end
