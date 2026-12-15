class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.54.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.54.0/peitho-v1.54.0-aarch64-apple-darwin.tar.gz"
      sha256 "351e592bc56f751df6b8309a91fd80a4a10d631f738015ceec663f5e66d145f5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.54.0/peitho-v1.54.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "acb09f5969b32a14fe5f8c16066601e0dd97f89337b133637578f7c61cba4910"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.54.0/peitho-v1.54.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49a27a083f80dd1dc845a4b3f7f584fc887a240370e93efbb0c1a3d0bafc8e22"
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
