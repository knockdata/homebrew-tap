# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.9 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.9"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.9/objectexplorer-mac-arm64.tar.gz"
      sha256 "70df9607937ae5ac93c54291e392b468d60ccde70b085c1e37a557d0df84ef7d"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.9/objectexplorer-mac-x64.tar.gz"
      sha256 "76ba1d279a80aa7d419a0f3d6533336e187014ce372910b2f6cd0359514f5f06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.9/objectexplorer-linux-arm64.tar.gz"
      sha256 "7c612b5baa537d16571fbef7b674fd37e82f9a526be38ffbb4102d343543b3fe"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.9/objectexplorer-linux-x64.tar.gz"
      sha256 "8280199b64959b14298ad3a3142117a6b3e2c8b32040caf03f4854df119af48a"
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
