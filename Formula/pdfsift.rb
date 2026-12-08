class Pdfsift < Formula
  desc "PDF to structured Markdown for LLM agents. Heuristics only: no AI model, no network."
  homepage "https://github.com/vitorsilverio/pdfsift"
  version "1.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.1.0/pdfsift-aarch64-apple-darwin.tar.xz"
      sha256 "292091285945244110d4289f519365d61fbbb4e069e058a55530389ead0b4602"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.1.0/pdfsift-x86_64-apple-darwin.tar.xz"
      sha256 "b23b9203aa49296d324d793b2e96b77abd78f0023ba6ec5fa7b889303d936efc"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.1.0/pdfsift-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "977157da1cec000352320d3535e1f0ff102861f253ad726b44fe8a77314d2285"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.1.0/pdfsift-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b4727ae7e09cbfb8a36c6635fb99790bc3391813333e5193a701558acf28c91b"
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
