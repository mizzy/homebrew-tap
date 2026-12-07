class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.52.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.52.2/peitho-v1.52.2-aarch64-apple-darwin.tar.gz"
      sha256 "757707d2fe4f566f6e47f92766f068784791eaf388e3df9ecbfe161df2747c96"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.52.2/peitho-v1.52.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73de9f97937002cba08346f34e390d628928df97b556d3cde059e0585d3fd6b4"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.52.2/peitho-v1.52.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc243deed7ba384d77cb1344c03b60b22253b03ee0ca0133636c42df0a482de5"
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
