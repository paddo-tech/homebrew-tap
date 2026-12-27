class TetherCli < Formula
  desc "Sync dotfiles and packages across machines"
  homepage "https://github.com/paddo-tech/tether-cli"
  version "2.5.3"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/paddo-tech/tether-cli/releases/download/v2.5.3/tether-x86_64-apple-darwin.tar.gz"
      sha256 "5b90f106d0b4363782d066c1e4aad553465df12a68b2ceb1ba9e919fc108bf9b"
    end
    on_arm do
      url "https://github.com/paddo-tech/tether-cli/releases/download/v2.5.3/tether-aarch64-apple-darwin.tar.gz"
      sha256 "74386f63267caa1d51fc3a61b1a1e8778d38a094d77849671ff9020fea9efd18"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/paddo-tech/tether-cli/releases/download/v2.5.3/tether-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2318dd6b74d6bd7bf9a34912c676c0f7738382933877f577ab208be2607e314f"
    end
    on_arm do
      url "https://github.com/paddo-tech/tether-cli/releases/download/v2.5.3/tether-aarch64-unknown-linux-musl.tar.gz"
      sha256 "88ccfe67fdd3ea6aec342f9fba67590c827bb83aec119c71d8c6c4cbddebbfc8"
    end
  end

  def install
    bin.install "tether"
  end

  def caveats
    <<~EOS
      To get started, run:
        tether init

      This will set up your sync repository and start the background daemon.
    EOS
  end

  test do
    assert_match "tether", shell_output("#{bin}/tether --help")
  end
end
