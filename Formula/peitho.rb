class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.51.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.51.1/peitho-v1.51.1-aarch64-apple-darwin.tar.gz"
      sha256 "bffd7995782d0d907814c2ed037ca7bde3b6b496ade2f72a7740cbae0eb196a2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.51.1/peitho-v1.51.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f8c37a4d5ecf70e81967729b21ad94f07e74b4ef462441529db1ae80a8de4231"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.51.1/peitho-v1.51.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0026e2eb42765c28fbd9ff9629ce1e57aa00e344a27520156f3bacb823a76abf"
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
