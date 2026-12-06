class Deskit < Formula
  desc "Clean, analyze and monitor your computer from the terminal"
  homepage "https://github.com/deskitdev/deskit"
  version "0.1.0-alpha.7"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.7/dkit-aarch64-apple-darwin.tar.gz"
      sha256 "fc7f18aecf60117606b59d8abb666d380a8a4722d845a6c0c31144668a36d42c"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.7/dkit-x86_64-apple-darwin.tar.gz"
      sha256 "2bb98c642ee97f85e75317413206c5a99f1b044ae5a5d20f682547d92cd2f665"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.7/dkit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "755dd89cde9768295d27900b021a15abcd6545bb3518add568882994381956ff"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.0-alpha.7/dkit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9b1f4e247fefde0852a1104edd01deab4aae13e78c2c78e33645c78e5e8de8b6"
    end
  end

  def install
    bin.install "dkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dkit --version")
  end
end
