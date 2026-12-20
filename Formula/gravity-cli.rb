class GravityCli < Formula
  desc "Command-line access to Gravity notes for AI agents and scripts."
  homepage "https://gravitynotes.app"
  version "0.10.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/tristanmanchester/homebrew-tap/releases/download/gravity-cli-v0.10.0/gravity-cli-aarch64-apple-darwin.tar.xz"
      sha256 "fa2929a5a66dcdd0c9f9c9b1aa0331c0b1f3cfedbd512790c9ee2e635eb8a93d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/tristanmanchester/homebrew-tap/releases/download/gravity-cli-v0.10.0/gravity-cli-x86_64-apple-darwin.tar.xz"
      sha256 "67a3fa86f3a10ead4eaf581228f3a2c7079aeb09f6d881f6bf4aabce5c542f04"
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
