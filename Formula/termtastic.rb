class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.8.3"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.3/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "c4cc8c08dc06589b5421da47f4c85699cd8171e0712971d7754446ecac665d3d"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.3/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "b1deb4cded97efdfd9f485735d507c049fa5931014aec743ea881b680be3f2d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.3/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "434d5f06f0e080b1d5a58504ae250f70ae40d1d1cd355defd1979067a7b57413"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.3/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "db7529e472ac50c773bffc83ebf6f9998fbd4cc25b834f15b7556cbd71401a36"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
