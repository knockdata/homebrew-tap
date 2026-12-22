# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.24 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.24"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.24/objectexplorer-mac-arm64.tar.gz"
      sha256 "74d01eb1b46923abb832c39c8118249d4474a227050383e96a78d4897c974e47"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.24/objectexplorer-mac-x64.tar.gz"
      sha256 "2cdcf81eaa2815df4e4f25aa101defac60eeb557c2f1fe874e492f0402efacf6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.24/objectexplorer-linux-arm64.tar.gz"
      sha256 "2553912810dc2d42182a43f6453b2879186bb429e12cce83c858d66840052aa2"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.24/objectexplorer-linux-x64.tar.gz"
      sha256 "272517d729438f4a4e38c249c38de273e1530beeee05a3066f8301efbb8b5d0e"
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
