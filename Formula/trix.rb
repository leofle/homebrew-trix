# Written by trix's release workflow (packaging/homebrew-formula.sh in
# leofle/trix). Edits here are replaced at the next release.
class Trix < Formula
  desc "Terminal workspace where coding agents live"
  homepage "https://github.com/leofle/trix"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.17/trix-aarch64-apple-darwin.tar.gz"
      sha256 "492aaba99f051c22091471f759845e059f84c036aa480bbd8e9a561cacefa35a"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.17/trix-x86_64-apple-darwin.tar.gz"
      sha256 "98fbc7261a53034c427c22d79e203357a81e630173eefe8baf68c30c9692f01f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leofle/trix/releases/download/v1.7.17/trix-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9bf34b325fe655039b878da82a24d5f10c7a5a3779b842bb93f6975867d8240a"
    end
    on_intel do
      url "https://github.com/leofle/trix/releases/download/v1.7.17/trix-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "86b0f30a95b0457ff7175f62738e2bbe16a7d6cfec45d6fc9836b3e215967802"
    end
  end

  def install
    bin.install "trix"
  end

  test do
    assert_match "trix #{version}", shell_output("#{bin}/trix --version")
  end
end
