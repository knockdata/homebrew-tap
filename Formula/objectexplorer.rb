# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.25 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.25"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.25/objectexplorer-mac-arm64.tar.gz"
      sha256 "e788b7cdf995e74e9b089dbcbf9dcf48947eac830eb3a409da5a8ff5488989ba"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.25/objectexplorer-mac-x64.tar.gz"
      sha256 "0174d260fb056a03b3894f7eef301fe00b76c2b720b20d318aa42cf7fa9d747c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.25/objectexplorer-linux-arm64.tar.gz"
      sha256 "4eea3d6590e25366cae22f7673545219b5057d021a07a98d5a12f10d7a459c20"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.25/objectexplorer-linux-x64.tar.gz"
      sha256 "81d0490edbef4af8cb46b152dbb754046162553c9e37bf45bd1e7a7562bb046e"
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
