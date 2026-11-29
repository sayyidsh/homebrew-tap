class Devtape < Formula
  desc "Record, scrub, rewind, and inspect terminal and AI-agent sessions"
  homepage "https://sayyidsh.github.io/devtape/"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/sayyidsh/devtape/releases/download/v0.7.0/devtape-aarch64-apple-darwin.tar.gz"
      sha256 "901f052bec1dbae97036eedeecdb74249a495dc156b0ce8b58529acbb4d91479"
    end
    on_intel do
      url "https://github.com/sayyidsh/devtape/releases/download/v0.7.0/devtape-x86_64-apple-darwin.tar.gz"
      sha256 "6db5aef1a0137cdc5ab68ff33e3491872b86073864045228cf15bce525597eb4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sayyidsh/devtape/releases/download/v0.7.0/devtape-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf406930939fee25f82c0c9b94c9e42262d8d5a3a6f7f574d40e49f563cf0f88"
    end
  end

  def install
    bin.install "devtape"
  end

  test do
    system bin/"devtape", "doctor"
  end
end
