class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.53.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.53.3/peitho-v1.53.3-aarch64-apple-darwin.tar.gz"
      sha256 "97ef61a0095a579f448f4d54b0cb0152c02b2e09fbde9ba9a76703f4d6fd9de2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.53.3/peitho-v1.53.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "846e6828b066d05df577fc1c23042f438b4f1094b8cac6010a5375701a2b0751"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.53.3/peitho-v1.53.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fe4ab5870103cecd132419b2e76e899a244db9cb4a4e45c284ae616460cde39d"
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
