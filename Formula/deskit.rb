class Deskit < Formula
  desc "Clean, analyze and monitor your computer from the terminal"
  homepage "https://github.com/deskitdev/deskit"
  version "0.1.0-alpha.4"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.4/dkit-aarch64-apple-darwin.tar.gz"
      sha256 "292aed7f7a740f3a460de71130d4668fb58a434f6fc6a9e3c5f772b8cf20680a"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.4/dkit-x86_64-apple-darwin.tar.gz"
      sha256 "c3c10b813bc45942915f087c97a4cefbc490ad7f26293d9b3f6baf0fa46fbc89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.4/dkit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4ac683a6e0d663434b01b916ea1a1582a6f1c82859496706a9e56662e0f2ee45"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.4/dkit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7bed1f348e19e65c3d8f7b72232defc6b44babcd6a46747f4024663a4cb46b54"
    end
  end

  def install
    bin.install "dkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dkit --version")
  end
end
