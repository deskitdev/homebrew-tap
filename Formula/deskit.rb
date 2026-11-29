class Deskit < Formula
  desc "Clean, analyze and monitor your computer from the terminal"
  homepage "https://github.com/deskitdev/deskit"
  version "0.1.0-alpha.2"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.2/dkit-aarch64-apple-darwin.tar.gz"
      sha256 "f37206ca677645beb9f912942f182cfd2a1ea56ea2e0d738992bb2d6ced3f423"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.2/dkit-x86_64-apple-darwin.tar.gz"
      sha256 "301009f4846adc720d8f421653832370d2fb24a0e3255028e4d2a9191c644950"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.2/dkit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "90c01246b30320387ec17f6ff70c834adae3351d6b5cd6ced729f2d29d197235"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.2/dkit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "20473dab52eba932fef15917a1af915dc0ed4dab744b23d9dc4b7403c00ad092"
    end
  end

  def install
    bin.install "dkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dkit --version")
  end
end
