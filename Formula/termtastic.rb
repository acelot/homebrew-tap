class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.8.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.0/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "bc713ad40c93d0960c1de76533bff28c597821de7081021faf2e33b7d94a1284"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.0/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "fe84ae8db89cecdda9d900a9a41e866fd02463f04fd124b0627e15fa17f10f73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.0/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1a65886fb5d6fa7f62c9fde9ae010f3523483160b22b70848c4d094897111506"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.0/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f8c5fb7a6a0cacdee8eb16669db4729ea841a978efddcb3a960cab978127b37b"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
