class Fasttlc < Formula
  desc "100x faster drop-in TLA+ model checker in Rust with bit-packed compilation (TLC-compatible)"
  homepage "https://github.com/danialhasan/fasttlc"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danialhasan/fasttlc/releases/download/v0.5.0/fasttlc-aarch64-apple-darwin.tar.gz"
      sha256 "d60b52ae78e7f31b43fe6f0d7305e015b45cc69fc8a3ad89c2ce9e0157b90d46"
    end
  end

  def install
    bin.install "fasttlc"
  end

  test do
    assert_match "fasttlc 0.5.0", shell_output("#{bin}/fasttlc --version")
  end
end
