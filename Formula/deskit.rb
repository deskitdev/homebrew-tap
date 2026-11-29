class Deskit < Formula
  desc "Clean, analyze and monitor your computer from the terminal"
  homepage "https://github.com/deskitdev/deskit"
  version "0.1.0-alpha.1"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.1/dkit-aarch64-apple-darwin.tar.gz"
      sha256 "b0b6e657a3a1fd2148c0578765931d8e239f55d69515dd99119ac71abeced357"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.1/dkit-x86_64-apple-darwin.tar.gz"
      sha256 "8180b8bd03de50f7764372f40b6ba21fed0bd4fc31ef3042d918eeb0f48b9dec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.1/dkit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7c2e9e295c32add78000efee53faee91d9d3afb720d37532e22b07ae1b05ca4f"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.1/dkit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a9c6e6f5662fd9621d4bf9d8b46d73779ca19c035b0d7a3823d05638f2d6d8b4"
    end
  end

  def install
    bin.install "dkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dkit --version")
  end
end
