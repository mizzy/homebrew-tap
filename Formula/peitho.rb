class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.53.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.53.2/peitho-v1.53.2-aarch64-apple-darwin.tar.gz"
      sha256 "32fe25bdbb95afd5fbe338507ade0e7248c786e8efe6987c03a037df461f25a3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.53.2/peitho-v1.53.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "64413bdb4436b6692d1248af31bf34502df3b94a9c3ec63e404e22fd7ce2ecc8"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.53.2/peitho-v1.53.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf164d9e86704a88735f739fe8f1cc18b514e6a0983f16369e944bd3c7d84613"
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
