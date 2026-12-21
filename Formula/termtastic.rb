class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.8.3"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.3/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "fdb1dbbd25b208406e4d554cb2db1aae7cc32ee29db45ae183c364b06a40f3f7"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.3/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "40f590d80bc5c6ad38cf4fb8085ed03a44ebb3f389baf6cdae3cea34b0ec4852"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.3/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be79edb093800f93b3c738b0e9cf2f3fb1c734a5104c49007e8e9b90a6097ff9"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.3/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9a7ec6e9a484a24cb54aa8130e60b5d8ae0be12b962958f1e8243c5ec8e38c4a"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
