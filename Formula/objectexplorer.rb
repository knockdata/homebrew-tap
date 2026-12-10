# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.12 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.12"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.12/objectexplorer-mac-arm64.tar.gz"
      sha256 "9b44b90f15c9a2577770e58ae12e3a371cc4e22138e25ce53ecf2567f6a4bc61"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.12/objectexplorer-mac-x64.tar.gz"
      sha256 "1f169c8ca23639df289d58a571f2bd17a855255873246e36a54be3b04061c460"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.12/objectexplorer-linux-arm64.tar.gz"
      sha256 "207b596261b9b81d28c1a727114b291070893f4f8cbed79dd1c0f3c7aab01e7f"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.12/objectexplorer-linux-x64.tar.gz"
      sha256 "2db57f2356b581583a66bd3f7bee6acf9520dfe2c63c178bb4725923e46a012f"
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
