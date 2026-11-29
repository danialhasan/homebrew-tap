class Everystate < Formula
  desc "Fast, TLC-compatible bit-packed TLA+ model checker in Rust (no Java required)"
  homepage "https://github.com/danialhasan/formal-verification"
  version "0.5.0-bitpack"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danialhasan/formal-verification/releases/download/v0.5.0-bitpack/everystate-aarch64-apple-darwin.tar.gz"
      sha256 "c4b32223a47352f80119ee6d2861189a1184edeaf0734dcb43205752be48329d"
    end
  end

  def install
    bin.install "everystate"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/everystate --help 2>&1", 1)
  end
end
