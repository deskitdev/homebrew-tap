class Deskit < Formula
  desc "Clean, analyze and monitor your computer from the terminal"
  homepage "https://github.com/deskitdev/deskit"
  version "0.1.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0/dkit-aarch64-apple-darwin.tar.gz"
      sha256 "8dc4734c5ae50e6828a4652c878bdcc861bd8b7db69867717676ea218fbbf5a4"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0/dkit-x86_64-apple-darwin.tar.gz"
      sha256 "2822342cb3ecdcd3b21cd5c5c3547e68b1466191e5e8812121dd243af3c9448a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0/dkit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "98aeae871f53791e495a82ac8cc89648b22b8df6e02a86abfb956ad9a42250ca"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0/dkit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "453fc2c4cfe2cd683564b5f9c1af9b25f1d7d43d5b743973f5beafd56bf378b0"
    end
  end

  def install
    bin.install "dkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dkit --version")
  end
end
