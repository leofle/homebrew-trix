# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.13/trix-aarch64-apple-darwin.tar.gz"
      sha256 "46ad6d87a5f41f42bce896dc1dbbf314d168164baa78ebc29850fbef8af410fa"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.13/trix-x86_64-apple-darwin.tar.gz"
      sha256 "a42ef4b27552e1f2d6194fd2db7d23b4dadf2498d7405b2a79562df9a182b75d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.13/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "355c933f7f3d27a55931fb65ac66d39714db045492a1a71da431a750ac1ae353"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.13/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cabc50d77eb3d282caea0026687d1840b6b47ab9d6a5e4d3572547a818e2719f"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
