class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.0.0"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.0.0/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "ce6dd94d166838dfbacec7dd852eaa40a818f4ea02130801e42be7a852d9c18b"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.0.0/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "1c7ced7c778e318cd49f2802b65d2c63b55e69865c32bcdfd8feca7c3ab36d9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.0.0/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "638e33137f4082c431cae005583c52f8ddf91ba27f021f86bed2d059dcc4ce80"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.0.0/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "50928f3a79cfed1fe9b0d59785b6227f7ef4f497daba9f014c9cd11bc29a4b9c"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
