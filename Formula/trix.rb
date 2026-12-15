# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.8.3/trix-aarch64-apple-darwin.tar.gz"
      sha256 "9f128cfff2af4bcdc378bfee1dd6f2e49b22007ed7e3d1eacdcbe976bdc21a0d"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.8.3/trix-x86_64-apple-darwin.tar.gz"
      sha256 "97b9ef5b61acabcc9db6461794ac0e56889809807f11f7e11bfbe1aca0aba4b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.8.3/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "40fef18b1c1e3b01bd313d76eb3f96e41ece2e13e5bf4095fc7bdff03d3853f9"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.8.3/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e448777d1cd550ffefe3d4daa34e67b6882b68f127eac12a22e395a7f64f8d2c"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
