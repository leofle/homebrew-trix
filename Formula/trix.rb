# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.10/trix-aarch64-apple-darwin.tar.gz"
      sha256 "e16b6a7e5cfb82b098c241b70046612fbd75b53b8d5924caefcc19871bfdb719"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.10/trix-x86_64-apple-darwin.tar.gz"
      sha256 "7d381365ceace29e02ad835a5071b3fbeeaa5c4119e07be7e2ab8aa502341c93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.10/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa5f65188b1997cc3ed3a384c680abdcc51585d15d137b97186603fa5dacf087"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.10/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "94916d953a4e0c0d670547bff4ef1f716923487cca01b45288471a1c4c98bf85"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
