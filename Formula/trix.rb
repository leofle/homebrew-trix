# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.14/trix-aarch64-apple-darwin.tar.gz"
      sha256 "12207a3d71b380d6c6479493b03907285954e6505db2e9355c340efc3f9d2860"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.14/trix-x86_64-apple-darwin.tar.gz"
      sha256 "3fe2d305735778955cae029be7f0a5d0f1b4c08bfce63d326a276dae530008c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.14/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c54da4044b173b38e92390cec27c136c16a7a07bf22d7430b8114c51238df1a1"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.14/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f864b726a10684899be7098ffea78e3191053070777ece04fcecdee40080febd"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
