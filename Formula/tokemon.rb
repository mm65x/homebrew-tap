class Tokemon < Formula
  desc "Unified LLM token usage tracking across all providers"
  homepage "https://github.com/mm65x/tokemon"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mm65x/tokemon/releases/download/v0.9.0/tokemon-aarch64-apple-darwin.tar.gz"
      sha256 "6319c2f259fdecfce2f467ce082ea1e1eb5b5cc87879bfa8fae853076e712709"
    end
    on_intel do
      url "https://github.com/mm65x/tokemon/releases/download/v0.9.0/tokemon-x86_64-apple-darwin.tar.gz"
      sha256 "8680561be4fe49f18ab177fc637d6bccb93ad634a89e0ba88924539f44cf5a12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mm65x/tokemon/releases/download/v0.9.0/tokemon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2c187e1d81c90767b91323656a15207ed1162678ade713f1d3352ea07a3b905c"
    end
    on_intel do
      url "https://github.com/mm65x/tokemon/releases/download/v0.9.0/tokemon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d07723b646afff32e97d73431706b8a3183c1138a0df02eb6045f92edcf3178"
    end
  end

  def install
    bin.install "tokemon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokemon --version")
  end
end
