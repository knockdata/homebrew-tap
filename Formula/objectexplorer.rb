# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.11 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.11"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.11/objectexplorer-mac-arm64.tar.gz"
      sha256 "d363bfa5cbc0f3d3dd7085efe83070bd87f242bce040e14b9f3ee4b5bd7b1108"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.11/objectexplorer-mac-x64.tar.gz"
      sha256 "770ee8acd9ecf0e38c58f31617b28c75058c382c04684544b5a3a9db52003eed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.11/objectexplorer-linux-arm64.tar.gz"
      sha256 "2268f12a7c9be8eedf9d3c4e1e6187c9edb22934f59d795c376796bbda3fbc04"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.11/objectexplorer-linux-x64.tar.gz"
      sha256 "b0d39f328fd80c798019d0121cd27ee9e05cdac6d58dc44cda07ef3bdfe88a5a"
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
