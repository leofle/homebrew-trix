# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.8.4/trix-aarch64-apple-darwin.tar.gz"
      sha256 "76652fc95921b1858016c3caa0efffa5b4fd72d9f3fbe2f6dac8d8757730d2e7"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.8.4/trix-x86_64-apple-darwin.tar.gz"
      sha256 "630cf834bb37cad10761abeacec3b25cbe8d97ac4a526727794745babcf17477"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.8.4/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d4cf2da9bbd1832494c51735dfb6bf9de64ed8fa5c49dc300858ff1721ed0254"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.8.4/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "832f29a925a5e82bc55db7e4958b441907f8a8526677965b25a0cf7a18ec2660"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
