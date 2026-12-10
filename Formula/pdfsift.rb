class Pdfsift < Formula
  desc "PDF to structured Markdown for LLM agents. Heuristics only: no AI model, no network."
  homepage "https://github.com/vitorsilverio/pdfsift"
  version "1.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.2.0/pdfsift-aarch64-apple-darwin.tar.xz"
      sha256 "8498be662ec8276042c08364e1b87ac229f96dfd4e460678be1fbbf6bfd0a39e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.2.0/pdfsift-x86_64-apple-darwin.tar.xz"
      sha256 "b4b4f037ece2ff4fa056a3f4d99419074ab8eaea496d6b79eba791ba1a1b84d5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.2.0/pdfsift-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a3e93c3815d1a4c6ad3bc861db86037b9702a3fd7fc2f7bcd194994b557344a7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.2.0/pdfsift-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d115eb37717bea3b6e97138c46d18e6c3f0d035ecd77a7f5b8a51cc3d6b70b66"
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
