class Pdfsift < Formula
  desc "PDF to structured Markdown for LLM agents. Heuristics only: no AI model, no network."
  homepage "https://github.com/vitorsilverio/pdfsift"
  version "0.7.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v0.7.0/pdfsift-aarch64-apple-darwin.tar.xz"
      sha256 "2caa0f63c5b6a725c186919a96400b3fcd00d0e7ee26018adc13927aed5a686e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v0.7.0/pdfsift-x86_64-apple-darwin.tar.xz"
      sha256 "9c6343b1e6654e61c5971022068d8e0beb301fed2b4ada49e8df988e74653c2a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v0.7.0/pdfsift-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "58de2882faf026205cf98278d7aa9d030a5d31c8999ae6f16c33f38883635556"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v0.7.0/pdfsift-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d8072cba1c7da1644d654498d0e3973f996f07f91e8600bf5749923df8c1deab"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-pc-windows-gnu":    {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "pdfsift"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "pdfsift"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "pdfsift"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "pdfsift"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
