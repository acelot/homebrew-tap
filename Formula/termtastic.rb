class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.6.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.6.0/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "1119f907660cd012fbdfcdff1d14d26db29cebae511b2c1031896ad6f2c45770"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.6.0/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "eb2b341ba649a4f3bd99a98501a2f629ba63c9d8963433b6e960276a3b8f65e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.6.0/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cbf772c226aee312289ea81c7be0bc0f99bb6b5b57149079107911c379d4220c"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.6.0/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6707bf70c3b33fc5c12b66466e93bb8c71e4070e5823de7af5b5b190cf88ab8d"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
