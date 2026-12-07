class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.52.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.52.1/peitho-v1.52.1-aarch64-apple-darwin.tar.gz"
      sha256 "f71b76d4911a9e05766a2741da9df5e664bf43b23a36dfd61db0da7711650d94"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.52.1/peitho-v1.52.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b84b77147163ac6b4c371372bcca7ecfbf4cb3f38950ef5304e0b04a36edf94"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.52.1/peitho-v1.52.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "998f221de61fbd7322d270d4947c0356b33ec2de8a1f55a9754ae3356b11cfe8"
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
