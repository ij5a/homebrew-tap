class Subrosa < Formula
  desc "Persistent, private memory for Claude Code"
  homepage "https://github.com/ij5a/subrosa"
  version "0.34.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ij5a/subrosa/releases/download/v0.34.1/subrosa-v0.34.1-aarch64-apple-darwin.tar.gz"
      sha256 "17e6c3fc1997ed12216ce4dee4e6f87e77976e5a6508b89998df34b37358c4dd"
    else
      url "https://github.com/ij5a/subrosa/releases/download/v0.34.1/subrosa-v0.34.1-x86_64-apple-darwin.tar.gz"
      sha256 "f88cdc7a83aab0bf087961d41928634baed1b20d37bfc8196e0ee83119f71f26"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ij5a/subrosa/releases/download/v0.34.1/subrosa-v0.34.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c13d747e4c0f48424c1726cc5cc5e4bf1741a88e1609239b8b3126652ea2c0b4"
    else
      url "https://github.com/ij5a/subrosa/releases/download/v0.34.1/subrosa-v0.34.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c97134b8a0bd3e9ec01edc7c8207e9d6bdc138f8839a7b78107275c24b85d58e"
    end
  end

  def install
    bin.install "subrosa"
  end

  test do
    assert_match "subrosa", shell_output("#{bin}/subrosa --version")
  end
end
