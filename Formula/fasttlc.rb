class Fasttlc < Formula
  desc "Drop-in TLA+ model checker in Rust with bit-packed compilation and lock-free parallel BFS (TLC-compatible)"
  homepage "https://github.com/danialhasan/fasttlc"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/danialhasan/fasttlc/releases/download/v0.6.0/fasttlc-aarch64-apple-darwin.tar.gz"
      sha256 "052305735724d90c2f3c3b00816736dd3a718f98b93334ea43e22d3104ec9139"
    end
  end

  def install
    bin.install "fasttlc"
  end

  test do
    assert_match "fasttlc 0.6.0", shell_output("#{bin}/fasttlc --version")
  end
end
