# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.21 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.21"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.21/objectexplorer-mac-arm64.tar.gz"
      sha256 "5a8ceb800464207e62973a19985f26b0b3d3654f899ccc866c3df69808d1490a"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.21/objectexplorer-mac-x64.tar.gz"
      sha256 "e534fa37430a27be912609d6d112e41bd58ffd161fd64fa4b47bb3022e04a101"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.21/objectexplorer-linux-arm64.tar.gz"
      sha256 "65043ba6f99f0ccaa661149a01ab6fb752871c7551530fedab55cb034150a5d4"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.21/objectexplorer-linux-x64.tar.gz"
      sha256 "f1062a6e6d0d62e6ef2a10a08ac4069db6b55fc75ecb8e2cda259df6d2d78e5c"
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
