# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.23 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.23"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.23/objectexplorer-mac-arm64.tar.gz"
      sha256 "65b54da9dbf44b456dfaa5d6188ff6055d16e3a78910f695a0111a824813dfae"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.23/objectexplorer-mac-x64.tar.gz"
      sha256 "e8c01c67b1d2b21c3cd66b411d648f6386c1b2b389aec06459a3fec768632804"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.23/objectexplorer-linux-arm64.tar.gz"
      sha256 "21f1a88c70d203c536a59725e2a6bd32e2eb34a8d7f1be918263550dcdd14d50"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.23/objectexplorer-linux-x64.tar.gz"
      sha256 "8c10a5bad332a9eacede57fae258af904a6492b10df8f5ce12fbd1a70dad692a"
    end
  end

  def install
    bin.install "objectexplorer"
    bin.install_symlink "objectexplorer" => "oe"
  end

  service do
    run [opt_bin/"objectexplorer", "open=false"]
    keep_alive true
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/objectexplorer --version")
  end
end
