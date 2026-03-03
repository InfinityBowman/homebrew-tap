class Portless < Formula
  desc "Replace port numbers with stable .localhost URLs"
  homepage "https://github.com/InfinityBowman/portless-rs"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/InfinityBowman/portless-rs/releases/download/v#{version}/portless-aarch64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_ARM64_SHA256"
    else
      url "https://github.com/InfinityBowman/portless-rs/releases/download/v#{version}/portless-x86_64-apple-darwin.tar.gz"
      sha256 "PLACEHOLDER_X86_64_SHA256"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/InfinityBowman/portless-rs/releases/download/v#{version}/portless-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_LINUX_ARM64_SHA256"
    else
      url "https://github.com/InfinityBowman/portless-rs/releases/download/v#{version}/portless-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "PLACEHOLDER_LINUX_X86_64_SHA256"
    end
  end

  def install
    bin.install "portless"
  end

  test do
    assert_match "portless", shell_output("#{bin}/portless --version")
  end
end
