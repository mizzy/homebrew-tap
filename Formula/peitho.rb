class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.52.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.52.4/peitho-v1.52.4-aarch64-apple-darwin.tar.gz"
      sha256 "5ef9c67b10bdcc5795b1397e864e202a9bdcf013058608dbcb4805e371dd5379"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.52.4/peitho-v1.52.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a476dc416cae00e9ab260b2d1c404d5711cf392ad3c77486deeba6f69a991d80"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.52.4/peitho-v1.52.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a073c2550b1bb887a6aed128e1d7d04017de73a3c2ca225d2d2ceb7c4847bdea"
    end
  end

  def install
    bin.install "peitho"
    generate_completions_from_executable(bin/"peitho", "completions")
  end

  test do
    assert_match "peitho", shell_output("#{bin}/peitho --version")
  end
end
