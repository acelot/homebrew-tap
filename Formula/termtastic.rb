class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.8.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.1/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "2486f16c4fad726b95f3e5ab46297ec437751925b1a8f3c4f56a9392a92a62e1"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.1/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "2d8e1608f6a29e3db909915bd1c878a022ef54974107a0ac5f4e16068c54e753"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.1/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a02ff9c9f8f0961230507fe4e5b4d12213ac190fb9eead928c9cc0a3f3fab8c1"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.8.1/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "752d8deb62c31cdf400f3111d83bab6678b2287d2d18ffd51e78844d7a33ad38"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
