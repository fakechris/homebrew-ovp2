class Ovp2 < Formula
  desc "OVP Next CLI"
  homepage "https://github.com/fakechris/obsidian_vault_pipeline"
  version "0.23.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/fakechris/obsidian_vault_pipeline/releases/download/v0.23.0/ovp-cli-aarch64-apple-darwin.tar.xz"
      sha256 "20fa2782cfbe1643a8242e97d9ba9dac4eaa1257680f03a6561eb8009073b229"
    end
    if Hardware::CPU.intel?
      url "https://github.com/fakechris/obsidian_vault_pipeline/releases/download/v0.23.0/ovp-cli-x86_64-apple-darwin.tar.xz"
      sha256 "48bdb058728efe31a28d423bc8f8034290b1b416dbfecc472cc44ae89774e04e"
    end
  end
  if OS.linux?
    if Hardware::CPU.intel?
      url "https://github.com/fakechris/obsidian_vault_pipeline/releases/download/v0.23.0/ovp-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e8fb8de48bc22a299223dfd59bbeff348b1d9ceb3602674d1c11618155c42e31"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin": {},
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
    if OS.mac? && Hardware::CPU.intel?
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
