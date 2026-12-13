# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.8.2/trix-aarch64-apple-darwin.tar.gz"
      sha256 "8819b437628b8f041cbeb2facaaca12d0a6a44adc384eb00c5d6196bee8ba43c"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.8.2/trix-x86_64-apple-darwin.tar.gz"
      sha256 "2fa6ff8caa16be775da39ec1f28ed4c1625be4a53a1b89bfb1bf3f0ddd24fe53"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.8.2/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "443c92e353e86d0f7bc2f38267236b3d648e5abb6eb1eb8736cf082d65179887"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.8.2/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfee2a1843d5d29048cfa9541769a408742607609e65f2e54eeeccb90b03ff90"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
