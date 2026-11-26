class Ovp2 < Formula
  desc "OVP Next CLI"
  homepage "https://github.com/fakechris/obsidian_vault_pipeline"
  version "2.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/fakechris/obsidian_vault_pipeline/releases/download/v2.2.0/ovp-cli-aarch64-apple-darwin.tar.xz"
      sha256 "c4444ccf76a559239af12bfbdbc8c90028152157f05bd0549983e48ddf0f75ef"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/fakechris/obsidian_vault_pipeline/releases/download/v2.2.0/ovp-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a78d5172be066d99bde575170c8df54d8c2cd524357ca03a3ba4ee9b4eac8e62"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "ovp2"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "ovp2"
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
