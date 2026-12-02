class Termtastic < Formula
  desc "Feature-rich Meshtastic console client"
  homepage "https://github.com/acelot/termtastic"
  version "1.1.1"
  license "GPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.1.1/termtastic-aarch64-apple-darwin.tar.gz"
      sha256 "9a832cd76dd743a40c7ad8e0726055effda86c2926ddad4a499b6357b7c2e984"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.1.1/termtastic-x86_64-apple-darwin.tar.gz"
      sha256 "d5040fea5b9b1557385be4e16f62e022dbd8608dc0c2298b532f1ecb391f8d44"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/acelot/termtastic/releases/download/v1.1.1/termtastic-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7717f7e62c63d395b57c84ad8c831ac88b4f5fb31c628842598f9ae056b03120"
    end
    on_intel do
      url "https://github.com/acelot/termtastic/releases/download/v1.1.1/termtastic-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a6e84ad88ff0d23992604040121b588da2204d27b8d2e919e634e6d0ced77c7b"
    end
  end

  def install
    bin.install "termtastic"
  end

  test do
    assert_predicate bin/"termtastic", :executable?
  end
end
