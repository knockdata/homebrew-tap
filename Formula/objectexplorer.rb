# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.26 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.26"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.26/objectexplorer-mac-arm64.tar.gz"
      sha256 "c3d00e470ddcdc5eb11d5494c3d9eb02a455aa03fe424f09aebd3b8214bd88d1"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.26/objectexplorer-mac-x64.tar.gz"
      sha256 "2f5b16fbb32fc37ebfb65614fa1adf8264c2d4ad2d82764f11ffa4045a55a223"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.26/objectexplorer-linux-arm64.tar.gz"
      sha256 "1480bd692de2c76a8728cedf0affe44c772e6b5d6123350c83aaf20e2fd0fa35"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.26/objectexplorer-linux-x64.tar.gz"
      sha256 "4c5087d56a6c9f8d799e059fe0a36022f7fd6a55797331083c7a747264a6e54b"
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
