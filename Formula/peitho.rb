class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.50.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.50.0/peitho-v1.50.0-aarch64-apple-darwin.tar.gz"
      sha256 "a4edff8d1a64e4dc8e7be1330ece1a68247d8c3ac389eab4a669f6a90a14bf21"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.50.0/peitho-v1.50.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "50f7109d1b519da6277012c5190abdaf59fe72d7fda00f9588761d0e61a97f5b"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.50.0/peitho-v1.50.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39a2b328f8a91b9b735ac7425036cf024c418af3c40e4b94ad3a7b5646678b2a"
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
