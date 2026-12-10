class Peitho < Formula
  desc "HTML-native presentation tool with Markdown as the source of truth"
  homepage "https://github.com/mizzy/peitho"
  version "1.53.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.53.0/peitho-v1.53.0-aarch64-apple-darwin.tar.gz"
      sha256 "3a6110ec84eb72c6f7c532b22e76dee7b93caa7b4a20ae8a716f61b7bc4f1077"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/mizzy/peitho/releases/download/v1.53.0/peitho-v1.53.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be0145097f0412c6cc047aa30b6e9f35fa8a199734b7e274183960f21a939c58"
    else
      url "https://github.com/mizzy/peitho/releases/download/v1.53.0/peitho-v1.53.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b7765757b069c980e55f03ba0306e8b7233da9bfece6245806434819bb8ffb3"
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
