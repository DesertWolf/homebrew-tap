class Rewind < Formula
  desc "Watch your AI coding partner's file changes live, as a scrollable timeline of diffs"
  homepage "https://github.com/DesertWolf/rewind"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.1.0/rewind-tui-aarch64-apple-darwin.tar.xz"
      sha256 "fa50341b1dc115062e80057ab298e752f0fff381884661de40fde38d49aa6fa1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.1.0/rewind-tui-x86_64-apple-darwin.tar.xz"
      sha256 "243f20b0a868690930cc1db5b379ea35d6986595c37bec977eab546fa4f7970a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.1.0/rewind-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "843d1c14490c63502b6beb1ba9accb8f706560bab455d5a5ddaa0e6829b414b2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.1.0/rewind-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "877699d4948a0b90d183952c85157063012728243f735d98e01195e411158410"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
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
      bin.install "rewind"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "rewind"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "rewind"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rewind"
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
