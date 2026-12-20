class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.8.2"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.2/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "86e3f98ddcd0887bff52f87a387a9f86f1c2ea3db22f7bdac7b7a789d144a947"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.2/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "a3b5b0ba295f3093ddd9930a30232a57ae7f10269cf3e6878b58d4406b207da7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.2/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "033fc41bb0c0d7b2cca256f7204345b03e23def7bc0d4caa761f9d682d04c9c1"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.2/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "12f840807f1515acc731fa1638f0dd9b33c1a9a07efa06d0097029ea646c02e5"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
