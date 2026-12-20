class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.8.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.0/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "96b5ef449bf5d9226347c5873cd0dc94a8e0d0ad0dc44196cee28fccae31d71b"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.0/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "2edb128425fd9dfc2ed886cee1b235875dbc49874e906addeaf6303f87b3dd1e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.0/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8e8427b68063b0f77e31b043031ca9c9130c88154a34613e7c468c00033317a"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.0/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "249f34ee6bf45cdeb7f0906dc77f257e8ed0e4f3a88952ce28ad81c5688ba2f3"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
