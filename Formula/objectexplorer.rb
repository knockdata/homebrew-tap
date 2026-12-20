# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.20 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.20"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.20/objectexplorer-mac-arm64.tar.gz"
      sha256 "72dfc68886e0409389925a3a68f17b3d2ad04a8c3f87817da6d1953297580a85"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.20/objectexplorer-mac-x64.tar.gz"
      sha256 "a7f21ef0903f6709c474b91c79cb1295ab3a5973c4d533d0bd3dca82542b54b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.20/objectexplorer-linux-arm64.tar.gz"
      sha256 "0d99e0376693863eb834b6db79468456ac5f3c402c0ac7cc97899dc7eb8aff5d"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.20/objectexplorer-linux-x64.tar.gz"
      sha256 "10b4e3b098f1ac36719a9de88f8e972a9e1dfae60283f6569979363261d9084a"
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
