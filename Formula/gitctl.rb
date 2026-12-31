class Gitctl < Formula
  desc "Clone, update and manage all your repositories from a Git provider"
  homepage "https://brunoribeiro127.github.io/gitctl/"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/brunoribeiro127/gitctl/releases/download/v0.1.0/gitctl-aarch64-apple-darwin.tar.xz"
      sha256 "8b28043c3bc11251e4e820d78089a1c5bd0bb71330d34be45dbd18f61dbd2ba3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/brunoribeiro127/gitctl/releases/download/v0.1.0/gitctl-x86_64-apple-darwin.tar.xz"
      sha256 "54d2967c1eb65dffb7b9273bfa2136e0a051148ec112457042cd024b2cca14e3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/brunoribeiro127/gitctl/releases/download/v0.1.0/gitctl-aarch64-unknown-linux-musl.tar.xz"
      sha256 "69482461df2bf5ffa5de3ee8e639ee9f8a9f465e9de219af5024cde07d79739c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/brunoribeiro127/gitctl/releases/download/v0.1.0/gitctl-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b6b9f057b3a176960bf7e170000ed9a797239aecc57550930a3ff871b3acb412"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-pc-windows-gnu":             {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "gitctl"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "gitctl"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "gitctl"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "gitctl"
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
