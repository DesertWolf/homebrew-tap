class Rewind < Formula
  desc "Watch your AI coding partner's file changes live, as a scrollable timeline of diffs"
  homepage "https://github.com/DesertWolf/rewind"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.1.1/rewind-tui-aarch64-apple-darwin.tar.xz"
      sha256 "94d1654589c65b7a07d75febd41086884297016964ebca75d67f06a3ad335c56"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.1.1/rewind-tui-x86_64-apple-darwin.tar.xz"
      sha256 "114df2b4c6ccb01752034a8b18135a810017356c85369231262376fb33271a35"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.1.1/rewind-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4a975e8190de125418ae3319809c0906fcb760268f468cf91444b2b5af266066"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.1.1/rewind-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f355579f44552ab31b8cd99ccbf5eab11e91945f005b6a9d9da5e1181bd41975"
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
