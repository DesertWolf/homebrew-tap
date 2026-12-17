class Difftrail < Formula
  desc "A live, scrubbable timeline of every change your AI coding partner makes"
  homepage "https://github.com/DesertWolf/difftrail"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/DesertWolf/difftrail/releases/download/v0.4.0/difftrail-aarch64-apple-darwin.tar.xz"
      sha256 "28b24e440c07b5147ab85dc7310eaaa52bcf6a37a2a2e2d948e5f360b2bb8bbf"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DesertWolf/difftrail/releases/download/v0.4.0/difftrail-x86_64-apple-darwin.tar.xz"
      sha256 "f23bf71adb476b61e0da6538b861a802f19f92b78021a322742e505cf216890c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/DesertWolf/difftrail/releases/download/v0.4.0/difftrail-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9c4223068eaf4bbaa54eb945a0884e01ee2bb228ee8619e7507344d30fae687b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DesertWolf/difftrail/releases/download/v0.4.0/difftrail-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "700e084bbed7274675ba48558993dac7856be3bc4f815f835967b0e8c8577713"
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
      bin.install "difftrail"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "difftrail"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "difftrail"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "difftrail"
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
