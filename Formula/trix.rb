# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.8.1/trix-aarch64-apple-darwin.tar.gz"
      sha256 "16b897ccc2d5f84d2a20899e34ab53460dde1252ac2c68f0643a96fab5c8fc1c"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.8.1/trix-x86_64-apple-darwin.tar.gz"
      sha256 "f9b1efffd449184de7e7674a9f428cbf1f2da74da18933093f078f23977547b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.8.1/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "380cab249811e9e331042db6e6a91a4a95207d973c34a13b2b9c0e394ee7285a"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.8.1/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "790746d0fb2af9d96bf15150bd60f9e0b3354384c8311ba4b68188a494ca5591"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
