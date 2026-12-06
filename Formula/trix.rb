# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.15/trix-aarch64-apple-darwin.tar.gz"
      sha256 "c29c2933c0a6e9a3c70c550d42eadd4047808872b01724d2d25ba9bd09bfc42a"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.15/trix-x86_64-apple-darwin.tar.gz"
      sha256 "734b6ff076c75002fe0cf00a057e958c7bbd5faec2e41200fd0d5511e7843912"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.15/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed105ba78f9a3eaad012be00437fd85514ea8bc3d3a8bedca08eb8b56b6a2463"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.15/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93f9fe047854ef33fc26ba51ab57f84ef9e3ff53e418851b729f5c26e1d9c049"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
