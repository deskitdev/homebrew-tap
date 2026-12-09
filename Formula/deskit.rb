class Deskit < Formula
  desc "Clean, analyze and monitor your computer from the terminal"
  homepage "https://github.com/deskitdev/deskit"
  version "0.1.2"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.2/dkit-aarch64-apple-darwin.tar.gz"
      sha256 "a5d80cec410086c0102c6198872544f41fad270d8017a1e3ec41254f61c5f710"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.2/dkit-x86_64-apple-darwin.tar.gz"
      sha256 "67bc041d5e08a9ca4587f0fae77fa2f7ee8cb773c5ea06e56e5efa815c024ce1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.2/dkit-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e0623ff40b2dcd560a8196c60c3bdb1b3b79e66f7ecb0593c8cabacf0e5fb7a4"
    end
    on_intel do
      url "https://github.com/deskitdev/deskit/releases/download/v0.1.2/dkit-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eba60ad5963f1a6e328f3ec39624a2957282e19adea3ccf436bfa916548e8807"
    end
  end

  def install
    bin.install "dkit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dkit --version")
  end
end
