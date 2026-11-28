class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.0.0-rc.2"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.0.0-rc.2/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "533d9e08c6095033347be462e9bb436feae68f9d0eb4e99121b51bc1f8198a53"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.0.0-rc.2/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "715939f45595358ca36c36a53766b552fec78ffb01b2dbfb6adef7728e7c6303"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.0.0-rc.2/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb22d9848363d8d4ffa1e44f0aeeb6424f48b9b903f7aca39d195f96446d264c"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.0.0-rc.2/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6405385f3db8cd12eea1696f65dcc1f5acce0d25b00564dba53b0b1cbec7a7d4"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
