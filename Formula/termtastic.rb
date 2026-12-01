class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.1.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.1.0/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "9bc93f8ed1832fc3a7079e0edc5a1e1d0d15af74d96445c89dedf626e80abfa0"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.1.0/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "817638ee7b198a15d7f372720c48e497cf5a45ca4b85932259a62e6abd0b2ad1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.1.0/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "241fe2abbb61bcc149d81b52075ccf2df9d0de426d1715a97ded978c9c6daad8"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.1.0/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "698a5dd885d7ee758beac15ec39c72bbee6ebff55f2da26f0c22faebbd4bf4fa"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
