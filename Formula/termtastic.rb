class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.1.2"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.1.2/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "dfcb1c7f59b053f54754ff58e1bfec8737dbed7d3e2b195e6d7cf963fcea7743"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.1.2/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "9fed333fbb497b1bcb9ca497ccea83c2a5e8680e23a7a91ee5a80e06da694799"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.1.2/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9fe0575f10d273a3fc6b56405f779d308d4767582a6fef82a364b757e1bf7e8b"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.1.2/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "747b001003ff571092893de3ef6d4a79f21eca0c06bbc8b1b239235bd363e605"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
