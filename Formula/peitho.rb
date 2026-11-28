class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.49.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.49.0/peitho-v1.49.0-aarch64-apple-darwin.tar.gz"
      sha256 "286ba13a037a705c66dcfe9e478a66d9211d3577dd1823ecfdf6e5a2cad3c112"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.49.0/peitho-v1.49.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95db9889d3dd744b40d93cdd454e903defb82e87a364d5d2bb4a7e953b137fd0"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.49.0/peitho-v1.49.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28f6859e3fc6145f88a1b16746c2b5f077a6f5b7bddad98fbfe790a20fca3316"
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
