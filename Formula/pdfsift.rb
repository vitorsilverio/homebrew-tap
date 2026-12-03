class Pdfsift < Formula
  desc "PDF to structured Markdown for LLM agents. Heuristics only: no AI model, no network."
  homepage "https://github.com/vitorsilverio/pdfsift"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.0.0/pdfsift-aarch64-apple-darwin.tar.xz"
      sha256 "d97133d223857e3cf128087eb52f1ecd9f20fe0f761d3008a5d4ceaa1dc15005"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.0.0/pdfsift-x86_64-apple-darwin.tar.xz"
      sha256 "9cb9d0c0ab7bdf285aa336247381efb70cc93d5a92a3143b8b6856017edbb07e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.0.0/pdfsift-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ed6182cdc3893593d4cd86955ef0e28d836edcafd8faec56624f2909ea0112cc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.0.0/pdfsift-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "92fc6c9bd1d5641d401e88789991d1922f2cf62c23194054b02abc827ef98807"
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
