# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.22 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.22"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.22/objectexplorer-mac-arm64.tar.gz"
      sha256 "a2ac6c302d0bb21d73de40c52013f0e97b325043a3fb3850f455bde2afaf8032"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.22/objectexplorer-mac-x64.tar.gz"
      sha256 "978d5da45a5def5d864add8f3a5fb0f5ac183f9e696855326c406dc98761851e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.22/objectexplorer-linux-arm64.tar.gz"
      sha256 "c46c656e5899ee79145060b8eb463767275d9b60caa5f7e7e7560012d491abae"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.22/objectexplorer-linux-x64.tar.gz"
      sha256 "a0596847ab64490df24b50013ff2d195c25286e9b97e5eae09612a1c773da39b"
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
