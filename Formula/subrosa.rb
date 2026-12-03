class Subrosa < Formula
  desc "Persistent, private memory for Claude Code"
  homepage "https://github.com/ij5a/subrosa"
  version "0.33.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ij5a/subrosa/releases/download/v0.33.1/subrosa-v0.33.1-aarch64-apple-darwin.tar.gz"
      sha256 "3ef1e61eafc23a75540c807605a54353feb939e4676eeab8d45c45f57b0ec946"
    else
      url "https://github.com/ij5a/subrosa/releases/download/v0.33.1/subrosa-v0.33.1-x86_64-apple-darwin.tar.gz"
      sha256 "be383b14495734ceeae028f42938ce9ee96f943e4a7a6fcc412988ec3132304d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ij5a/subrosa/releases/download/v0.33.1/subrosa-v0.33.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cde01b2d889c064e07c9576360ec4ddf8ee2adbbc015f76e4f4f4892f38c5b89"
    else
      url "https://github.com/ij5a/subrosa/releases/download/v0.33.1/subrosa-v0.33.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "cdc4d981f01d137f483f085f7fc6ee6b791904f95c62872b29e22f69e203ef98"
    end
  end

  def install
    bin.install "subrosa"
  end

  test do
    assert_match "subrosa", shell_output("#{bin}/subrosa --version")
  end
end
