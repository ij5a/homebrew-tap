class Subrosa < Formula
  desc "Persistent, private memory for Claude Code"
  homepage "https://github.com/ij5a/subrosa"
  version "0.34.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ij5a/subrosa/releases/download/v0.34.0/subrosa-v0.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "c2a0ff58cd1f1c8c22aa96ba39721a1042bf63902cdd89b77c3e72a0ac0dc262"
    else
      url "https://github.com/ij5a/subrosa/releases/download/v0.34.0/subrosa-v0.34.0-x86_64-apple-darwin.tar.gz"
      sha256 "e4cf941e0f7e5f28d3b731fc5de5cfd7821e320b3569663acf364bee8abddacd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ij5a/subrosa/releases/download/v0.34.0/subrosa-v0.34.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f04b6d637d4abe0a5c673ae4d867431dd80dfc8cf2f7880b48e0c9f0767a27f6"
    else
      url "https://github.com/ij5a/subrosa/releases/download/v0.34.0/subrosa-v0.34.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ec53070e1d974dff0a5ce08eb506b0bebbf9367b90cbfd195d170fa45c0e7604"
    end
  end

  def install
    bin.install "subrosa"
  end

  test do
    assert_match "subrosa", shell_output("#{bin}/subrosa --version")
  end
end
