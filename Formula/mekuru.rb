class Mekuru < Formula
  desc "Slide compiler."
  homepage "https://mekuru.dev"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/petitstrawberry/mekuru/releases/download/v0.1.0/mekuru-aarch64-apple-darwin.tar.xz"
      sha256 "a5ae0ec11a023e2bdbc8bc5f6ae9791fb3746c86007dafab387213b7204c27cb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/petitstrawberry/mekuru/releases/download/v0.1.0/mekuru-x86_64-apple-darwin.tar.xz"
      sha256 "d769a54c8244f6af7503ef27bf5f6538bd0c47ed77501b70e7c5ab76033d5d50"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/petitstrawberry/mekuru/releases/download/v0.1.0/mekuru-aarch64-unknown-linux-musl.tar.xz"
      sha256 "26a5bd8362c76a2d2f6fba4b98c54b43c94e8e49692c6c5fcc7f0e05a9423326"
    end
    if Hardware::CPU.intel?
      url "https://github.com/petitstrawberry/mekuru/releases/download/v0.1.0/mekuru-x86_64-unknown-linux-musl.tar.xz"
      sha256 "9b8fc3828eaa2fd6cac25c454b0fbafad180e3f1fbd627385de9b059412981c3"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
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
      bin.install "mekuru"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "mekuru"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "mekuru"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "mekuru"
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
