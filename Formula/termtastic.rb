class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.2.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.2.0/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "e76a6d0f465730bd1291b4dc6cd38400667592b4a03e6532b66f729f3b366027"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.2.0/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "3fbf6599c2d34ec2c0c816ad8d50b9201858c82451629abc7a415c15d3d3e845"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.2.0/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4d233786e593fac0b5bda5535f7d20c74f9e3504242b7ae55d8ace4a14540544"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.2.0/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "19842de3ddd08be7d74e3ee9944cf3ad805d7a3db8d3a8758ed127af3bb0aab5"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
