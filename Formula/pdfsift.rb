class Pdfsift < Formula
  desc "PDF to structured Markdown for LLM agents. Heuristics only: no AI model, no network."
  homepage "https://github.com/vitorsilverio/pdfsift"
  version "1.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.3.0/pdfsift-aarch64-apple-darwin.tar.xz"
      sha256 "4c7ac4308cf7b182e144993fa18f2a715942aa7e310437d019872d7af7757784"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.3.0/pdfsift-x86_64-apple-darwin.tar.xz"
      sha256 "ba55b6d4e8d5e0fe457b8e1723e89d5dc8fff9cf130ee381255775bc916efc24"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.3.0/pdfsift-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1bf52072d01427e4248687779e434e987afeae5492d092efc2f5f85ca32691bc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/vitorsilverio/pdfsift/releases/download/v1.3.0/pdfsift-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "760da66167c4139df707559b4ccc968a400c8e61bf4de59769035dd1a2325fc3"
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
