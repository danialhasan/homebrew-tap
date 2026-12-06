class Fasttlc < Formula
  desc "Drop-in TLA+ model checker in Rust with bit-packed compilation and lock-free parallel BFS (TLC-compatible)"
  homepage "https://github.com/danialhasan/fasttlc"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danialhasan/fasttlc/releases/download/v0.6.1/fasttlc-aarch64-apple-darwin.tar.gz"
      sha256 "ab2ea2350f6dd1904db352189ec33c27ee9b92c7a1c8d47d541eea9b72d76d91"
    end
  end

  def install
    bin.install "fasttlc"
  end

  test do
    assert_match "fasttlc 0.6.1", shell_output("#{bin}/fasttlc --version")
  end
end
