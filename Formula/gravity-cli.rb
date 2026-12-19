class GravityCli < Formula
  desc "Command-line access to Gravity notes for AI agents and scripts."
  homepage "https://gravitynotes.app"
  version "0.9.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tristanmanchester/homebrew-tap/releases/download/gravity-cli-v0.9.0/gravity-cli-aarch64-apple-darwin.tar.xz"
      sha256 "84ecc75b388bd61a6281ba8a6e7c2ec11009ad1effc9847dcb6d9407ad5c219f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tristanmanchester/homebrew-tap/releases/download/gravity-cli-v0.9.0/gravity-cli-x86_64-apple-darwin.tar.xz"
      sha256 "fba07523e0aae00d0665f288fa98756b57392a5d90633898f0d1b62490225933"
    end
  end
  license "UNLICENSED"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "x86_64-apple-darwin":  {},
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
      bin.install "gravity"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "gravity"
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
