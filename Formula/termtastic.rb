class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.3.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.3.0/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "d1fea4c2d3c00f53620d91b579eb006d9eb59ee0e0e9f042a0a6490a1fb806e1"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.3.0/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "9aa7f5b4aa1d9ebf3790861fda90415c3625445e1c222a0dc4dfc91f10dfe729"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.3.0/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "53cc7302947000e1765d612877975f98e6dce595a12f08e1539da92da468bd61"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.3.0/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b61363eb0cf8e89be1f1c47bfd2ea930fec47e997dddf8ff12db424e68d39f83"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
