# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.11/trix-aarch64-apple-darwin.tar.gz"
      sha256 "04e19dd9a1b90724fd9c3ec775ae7ec9b60a416c445edfbbaa83ec310cd74fc9"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.11/trix-x86_64-apple-darwin.tar.gz"
      sha256 "d8d0b895c893008c1d6114f12a271d2368c98db775bed22331cbcf8bf82ff789"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.11/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d29b635b88994977e1c39a5aa738f3be5152a6be974dcfa75ee6a5e3e5655803"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.11/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e650abb53543935a4267f4d0e72f144a7567e20dd62edb72c317bfa57f4143b0"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
