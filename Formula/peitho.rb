class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.51.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.51.0/peitho-v1.51.0-aarch64-apple-darwin.tar.gz"
      sha256 "530a04f5cf9602193f494ca37f92bd5e03408fcc8251943f04d4afb098175917"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.51.0/peitho-v1.51.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "410e6305d627f5249fea8f6f822af19e82f48dca596a5b8be37f11addc414d53"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.51.0/peitho-v1.51.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9365be1a4c7384633b465bffe66535af397b8ff784746ae1a96feade32e0122"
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
