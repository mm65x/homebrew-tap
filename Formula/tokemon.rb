class Tokemon < Formula
  desc "Unified LLM token usage tracking across all providers"
  homepage "https://github.com/mm65x/tokemon"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mm65x/tokemon/releases/download/v0.11.0/tokemon-aarch64-apple-darwin.tar.gz"
      sha256 "cd44bcad3b3f39bb24cf212971f4a539afe0f47bd7b3cd815073a00ed588a53a"
    end
    on_intel do
      url "https://github.com/mm65x/tokemon/releases/download/v0.11.0/tokemon-x86_64-apple-darwin.tar.gz"
      sha256 "215cb528c298660243b65491067b85dff0a34b2054633d71fd5443cb1d23079a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mm65x/tokemon/releases/download/v0.11.0/tokemon-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9522439954e87c1dfb80b6c6717325c2fe6f977b8b45011707f2fd493f740e27"
    end
    on_intel do
      url "https://github.com/mm65x/tokemon/releases/download/v0.11.0/tokemon-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32caf642ee7981260d2bbdae33b959c688f78e18960aa9710865db3ec37bbd55"
    end
  end

  def install
    bin.install "tokemon"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tokemon --version")
  end
end
