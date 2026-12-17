class Rewind < Formula
  desc "Watch your AI coding partner's file changes live, as a scrollable timeline of diffs"
  homepage "https://github.com/DesertWolf/rewind"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.2.0/rewind-tui-aarch64-apple-darwin.tar.xz"
      sha256 "b2f04f233756ee2690a76e87877f017eea6a417e060b44795949047e9297abb1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.2.0/rewind-tui-x86_64-apple-darwin.tar.xz"
      sha256 "fad2ef01a905a4039a03d8c815e2fcaac25a3027a29c1106f8d3929adb79cbca"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.2.0/rewind-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "57d951899a2e089cc7e699a4f6637ec5666e2fd017048c34256b2346557f064e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DesertWolf/rewind/releases/download/v0.2.0/rewind-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b7fe19ba1e81d83f952432fc4ee6e8405a5a17d51375484e90c91512a9097f8f"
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
