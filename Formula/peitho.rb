class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.52.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.52.0/peitho-v1.52.0-aarch64-apple-darwin.tar.gz"
      sha256 "bea97195238120e2f603a0752bd8c03839e8196041f990bceee5f92dff53dee9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.52.0/peitho-v1.52.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b2ee237b28dcf88ac930b1cca0e1151bb6d646aa89dec4f7a1dbd1f76e054a5"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.52.0/peitho-v1.52.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a8b6cc4a3944860e6a3f1e1c5172f6f2c72663a1022e6c4a32deaba52cfaf7df"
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
