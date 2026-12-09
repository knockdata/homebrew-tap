# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.10 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.10"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.10/objectexplorer-mac-arm64.tar.gz"
      sha256 "ffa4b9e62b0824946486dedee6fc2c53042e2a4500132c25ecab958623adf992"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.10/objectexplorer-mac-x64.tar.gz"
      sha256 "ac9e43c02d980dacb97ae3b9368ef8dc684a412771d822b4c508adac06b01ef0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.10/objectexplorer-linux-arm64.tar.gz"
      sha256 "c448d0686c80c9b585ebc137ef7868eea86a049ce46d0e5bad5ff4016ac5a9fc"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.10/objectexplorer-linux-x64.tar.gz"
      sha256 "3abf7b77c1ec3614a17ae2246d18f12c630a2f933084e15eedc66d65c914111e"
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
