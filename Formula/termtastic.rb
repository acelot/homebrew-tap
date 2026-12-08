class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.4.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.4.0/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "365739f7d7540b37f33ef76eee7caa088d39c007a10926432d8538138c57615c"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.4.0/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "4bd43946066225a48d97303130520749060d876be0aaf224db9c7292c18d4af6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.4.0/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a79a4b34b7bb5685640d7df6b6a54d8c0d016cf2f1e59c82019cb4ef1489d74b"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.4.0/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8495f290d8802f73b6db0c4cfde500842b8ff47dac1c1b455169ffcaac59adb6"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
