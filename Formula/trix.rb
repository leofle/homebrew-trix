# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.19/trix-aarch64-apple-darwin.tar.gz"
      sha256 "bc7e4298d90938964dabd0821f182e7161f80cddeda1af4a913a60dd9af0aaf5"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.19/trix-x86_64-apple-darwin.tar.gz"
      sha256 "4cd9375743f69501568fd66692416b4cbedf29030de01c1be980f4ccbd641d62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.19/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "488004c0a053ffec0abedcbf8a7bff8fa06dafdfce0558d62cafa02be06cac7c"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.19/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5104d13640b466a584c303f2c561c70da75322cc28a9bb68f690eea78d2aa7f2"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
