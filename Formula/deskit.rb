class Deskit < Formula
  desc "Clean, analyze and monitor your computer from the terminal"
  homepage "https://github.com/deskitdev/deskit"
  version "0.1.0-alpha.5"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.5/dkit-aarch64-apple-darwin.tar.gz"
      sha256 "1d420ff924777e418bd7040f9f578d296d491dd7529da09cce9e61a18ab1e8a6"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.5/dkit-x86_64-apple-darwin.tar.gz"
      sha256 "7d9be27cb9f831e3208c05e73336dde395746bcb51ea0c012ca7701a1c40be93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.5/dkit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b1dc0e3abcd9674253cce09c0cef074fc647a0abc7636be11db84edf26ab628d"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.5/dkit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "81d676ac3e7a0d145698e37a115ea7748a5cced9292e4e71901866286bef82ef"
    end
  end

  def install
    bin.install "dkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dkit --version")
  end
end
