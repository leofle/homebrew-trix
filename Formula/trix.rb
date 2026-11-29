# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.9/trix-aarch64-apple-darwin.tar.gz"
      sha256 "c6acb659452a551a322ae9b042ac6585f30086c9c88a1844a4ad8199de067854"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.9/trix-x86_64-apple-darwin.tar.gz"
      sha256 "788c3c4c1a1c679643c9e2a16e576a5796e1e82495e0183cf63d53c4717be461"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.9/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2ec14b88ca465c8debb8262cac48d5b8668c59a9d590fff88f4e9ed0f1696fb2"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.9/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "69bd3b3db32824e55be5bdea5cf2973a621bbaf01aabc1cdeb0b4dadda0e5c40"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
