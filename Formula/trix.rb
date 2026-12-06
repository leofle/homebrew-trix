# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.16/trix-aarch64-apple-darwin.tar.gz"
      sha256 "e7426a73b1da473e9a79b332f675d4d168aa6ae8de929d601b4e90f03fb6e3b8"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.16/trix-x86_64-apple-darwin.tar.gz"
      sha256 "863ceb0f9b48fd5a96b9bcff641db96ec7bf73e3359b7db38fed1b080df2d440"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.16/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2401941e83ee39d43780fe3f9c145df983f01f0c5b73a3e27e2c6052e79c7c3"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.16/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f09ee03046fcc053d2014b68935e4406ccbae2528121d7b438fe556c556629db"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
