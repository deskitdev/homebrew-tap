class Deskit < Formula
  desc "Clean, analyze and monitor your computer from the terminal"
  homepage "https://github.com/deskitdev/deskit"
  version "0.1.1"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.1/dkit-aarch64-apple-darwin.tar.gz"
      sha256 "4a9f0c1b73929f7b39d9879ca8a45dff1e0aad5018d2472410120ab4cbebb878"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.1/dkit-x86_64-apple-darwin.tar.gz"
      sha256 "9646a30665e69fb579d69a8bcf43b0e730c3fec685275c942b4475f8cb20707b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.1/dkit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "267c5fe2eac2c44f829babc10183446faf375a8267e7a8a4de38d8575e65c5ae"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.1/dkit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a0ed59f5c21f4f5825586bbd8453339e15709c05b892bd810198550d7bde5dfe"
    end
  end

  def install
    bin.install "dkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dkit --version")
  end
end
