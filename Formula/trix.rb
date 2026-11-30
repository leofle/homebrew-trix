# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.12/trix-aarch64-apple-darwin.tar.gz"
      sha256 "c02fa1ad05fbe8eb0b0be4fdb82f5bc720ee453e5544313c27c2c6f680a24600"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.12/trix-x86_64-apple-darwin.tar.gz"
      sha256 "1bf81bdb499fd2d71d0d0e8e497425cf7edddb0af033cc7af6fa3f254ec72cb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.12/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "15386a5fa6966b34b5cb45dbe7e6ba1b3b7282e585f62dd3d69c844d221cc875"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.12/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3647302b25185ee662ca3ceaaa74c45732b6c1a1a87a50bcbb3ea6a00ee9d3cf"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
