class Repokb < Formula
  desc "The repokb command-line tool."
  homepage "https://github.com/taninvova/repokb"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/taninvova/repokb/releases/download/v0.1.0/repokb-cli-aarch64-apple-darwin.tar.xz"
      sha256 "6c9a317dcbf9c489981729ba8f8033ee6da6c1e64c99792613989860873f782d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/taninvova/repokb/releases/download/v0.1.0/repokb-cli-x86_64-apple-darwin.tar.xz"
      sha256 "ee578d1ae84393536bd02c33fb07564397cecee0675c91fab45b4578827e3fde"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/taninvova/repokb/releases/download/v0.1.0/repokb-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "caa703e315eba67fd06aa119171b36f43844a325d5eaba7ee8c2c3e2fc902db5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/taninvova/repokb/releases/download/v0.1.0/repokb-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "de990f91dd65f1950eaaf5b22ca3412588583359e51f92027f0922a38f1f7602"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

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
      bin.install "repokb"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "repokb"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "repokb"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "repokb"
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
