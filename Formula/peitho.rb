class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.53.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.53.1/peitho-v1.53.1-aarch64-apple-darwin.tar.gz"
      sha256 "03d757ba89d7a962a8a4d3ccafc1eb7ce85f9f473cace4e005c55e9c55c38f62"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.53.1/peitho-v1.53.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "da3c530ac8255a76bdedc023f3cbfbb575446542cc4a5646fe5ad429f736847f"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.53.1/peitho-v1.53.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a0619810deb1d963e6d075f94da12ca6d5a2496beffbadc9115fb74efb481fc1"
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
