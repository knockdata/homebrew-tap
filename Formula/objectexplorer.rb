# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.8 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.8"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.8/objectexplorer-mac-arm64.tar.gz"
      sha256 "657351ff73abf3315448bbb9f8e0b3ea889ae6ee6a3d6d6d7fc93d17eab022ed"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.8/objectexplorer-mac-x64.tar.gz"
      sha256 "c194544d8beb9f2e8d01938ea3eb5e9c4019cad050b6db30c589b6c5ae1e8cb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.8/objectexplorer-linux-arm64.tar.gz"
      sha256 "e1f9a61e0314e250eac905931e1ec3dc980f06870c88dfb615c31a036d692a18"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.8/objectexplorer-linux-x64.tar.gz"
      sha256 "fcbc2ee892428790d30cbdddcd93af718673ce2eb10bd9739b8cdecfdcc8d360"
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
