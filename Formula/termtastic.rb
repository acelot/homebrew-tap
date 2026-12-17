class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.7.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.7.0/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "f8f84e1775d48c8165535eb7e5dda2d69ddc0d3394aa8b80238b69903b732dde"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.7.0/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "d99b7d8c2e3484e463876a040f044120ab7e20424d325f334fe0f7dc2c0ec9f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.7.0/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7097ea05e4c73c9a0eaa85e15d60f4cf700f44231188831e55b90ba3eafa68a4"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.7.0/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "28b4316e95b16617fd4137b3ca7a0251140947de6effbe9b3bf30177d92cff11"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
