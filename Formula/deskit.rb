class Deskit < Formula
  desc "Clean, analyze and monitor your computer from the terminal"
  homepage "https://github.com/deskitdev/deskit"
  version "0.1.0-alpha.3"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.3/dkit-aarch64-apple-darwin.tar.gz"
      sha256 "149b3215c13ef46c6cfce1fe392716d838a3fbae9e04ac6f840cf544e401264d"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.3/dkit-x86_64-apple-darwin.tar.gz"
      sha256 "b282054fc65278f7e4c2cb705c7a0cc03da9c77c7f5b6abf4f3c5187a8944b1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.3/dkit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b1e2f35d3c7ee247c175ff85a1589cff2bb997dd78b2040f01a5d5bdaa7f3b54"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.3/dkit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "de47d05f726174723e506b6fb02729a1c2327897354b41da4395976e7c2c5da9"
    end
  end

  def install
    bin.install "dkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dkit --version")
  end
end
