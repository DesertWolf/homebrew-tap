class Rewind < Formula
  desc "Watch your AI coding partner's file changes live, as a scrollable timeline of diffs"
  homepage "https://github.com/DesertWolf/rewind"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.3.0/rewind-tui-aarch64-apple-darwin.tar.xz"
      sha256 "30f5ae3a314de743d6ec7a4b74bf7b7cd5b2d1f8b69817972a68848b9c761ed0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.3.0/rewind-tui-x86_64-apple-darwin.tar.xz"
      sha256 "16601afaf696f9bb42254d0cdd9f65b3ffddc9f97472584a75b2985218d0c45e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.3.0/rewind-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a899b7e03f0525aa6ec2ed8cefca85e2d37ca4a7015d990900e9d6ad17366405"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.3.0/rewind-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "61548d2ad12aa207f7579b709eb55f1a96498650b62de0c5d5374b0688ae91f5"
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
