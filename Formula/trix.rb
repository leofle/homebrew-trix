# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.18/trix-aarch64-apple-darwin.tar.gz"
      sha256 "81f66f2c5fe8bc49473300bdff8f972aef8d330bc393e7ae7f11436260cfde9d"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.18/trix-x86_64-apple-darwin.tar.gz"
      sha256 "867191edfd946faa744ef5ca7a3fcbc919c780183ab44a05789518f170ff1999"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.18/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c282bf07372ecc02ef5ac2034ff26918ced9d3ca2c2d5ece3c8e0cc96a676084"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.18/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8015efa21617adfa3f3cf8828a8e06698315e2e6741fbba56c4e6c8a60531d32"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
