class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.52.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.52.3/peitho-v1.52.3-aarch64-apple-darwin.tar.gz"
      sha256 "9e65ff26e4c8f2fa10a460c46af294167c65d2f83bea8dfeb5acf727c89200d9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.52.3/peitho-v1.52.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "18df53bf14d9ce8096c7935b6ec5f5e2a2906dc753eb25272841c51566348b73"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.52.3/peitho-v1.52.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "77ccee2b7a8c19cac6adb17b110ead74c2bf5e0af52d24ca4054b06a31069c51"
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
