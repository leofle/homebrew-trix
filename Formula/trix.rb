# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.8.5/trix-aarch64-apple-darwin.tar.gz"
      sha256 "8f3f674443006def2935dd02161598e1ee615d091a9e93e0595bc023f49c384b"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.8.5/trix-x86_64-apple-darwin.tar.gz"
      sha256 "1d4fea2d2123ffb0ecb5d2326536dd0a4826c6ec653b942bb0e81ff48e73f893"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.8.5/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "adafc1a16023030e78bc270c6b5c86b377adcb1bd204e06d1d42609bed4b0c71"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.8.5/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "920897d785ee51ae17dc24b3914937fca5dacaca7ae935ed883d81a5f573c13b"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
