class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.5.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.5.0/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "72a8a5f52998b3b1066fc2cc67365330b099da96f95aaefdfd763fb8cb344f7a"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.5.0/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "b7b16eedcd8aac9634640afdfd306a57d86ffb980f79a157799a776d726b4d90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.5.0/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "72947410f968c204d8547b2af76dcf0b4390f3d19018a425d21d76910c0651b2"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.5.0/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "da631482c44d618024c7f7942de1eda9545f96aaf4548f94f93a43e448d30c0e"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
