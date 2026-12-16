class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.6.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.6.1/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "0369bbf865dd522b529787f1e262af6d4fda7f3dab545a46cc4f0774d40f4ff4"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.6.1/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "beb716d321fc316ccfb0a583fc92b1cfe39ccddf9e331f456995d807a9551830"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.6.1/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0feccf28221eb933fd846b79b5c342ca2eca3d26cbd5883237f74934c0eb1345"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.6.1/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "57c6df95218618829d82c9022f571a3cea6301ba77e9d3a2cdec0d470c7e5b70"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
