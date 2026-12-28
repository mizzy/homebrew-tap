class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.54.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.54.1/peitho-v1.54.1-aarch64-apple-darwin.tar.gz"
      sha256 "cfd3eee3272789eff498d32fb7224e3e0554aa2f2d3e0e46e4e4ed608cc4db1c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.54.1/peitho-v1.54.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e3600bb8e3193932a5ccbd842e944f0b3ac0c1e9c17d8ba901fc789b9bb0ddb1"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.54.1/peitho-v1.54.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "24fee508c0683e648187ee20216d62b07dff4d375fa29debced86dcdf3be77ce"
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
