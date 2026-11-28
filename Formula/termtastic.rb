class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.0.0-rc.2"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.0.0-rc.2/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "bb8fe9dc825aa000b16a4fcc33f2e5d65feaeaf4a3628af3a3cf0f9a719dd90f"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.0.0-rc.2/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "b9a8c9b078a2f7e8329a96a75d3b1bc39d1f5d26cab3875235cb42fd2dc88844"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.0.0-rc.2/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24bb97ee3bb3982fe3fea2a172c29c95095c7526acb9300b0c1acc0603075d2b"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.0.0-rc.2/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "63e5975749e275f41201f6c95581f7fdf7b37283f524f38593ba383636f0b1c1"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
