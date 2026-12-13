# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.8.0/trix-aarch64-apple-darwin.tar.gz"
      sha256 "211c49103ced63eb5d366f6e7bb1e6e50eca08b1dd012776d2f5dd14102a9a9a"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.8.0/trix-x86_64-apple-darwin.tar.gz"
      sha256 "9e8e4fecfc28ef5ca47445db09cfc96685bc2e404888cddf437e8a0c8a3935c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.8.0/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c963ca861e7a98a7b646ef2055c5f3ce51b60f6f2f46e0792d5677617576621e"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.8.0/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6d5a863219cfc073a0be90862ae05ab80468e53de0cdc79373972298b3ef4e74"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
