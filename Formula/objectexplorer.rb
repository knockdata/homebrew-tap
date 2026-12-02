# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.2 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.2/objectexplorer-mac-arm64.tar.gz"
      sha256 "4e2c43847463478b25fa9d46b85915d065f6183af65ef3b8dd638f9593fb5ace"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.2/objectexplorer-mac-x64.tar.gz"
      sha256 "6b897de3abec433fb70beedff54d93216da2b6d70023a896751f8a311ca4afdb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.2/objectexplorer-linux-arm64.tar.gz"
      sha256 "8553dfe35ea174bca74692be5af797db99bc9a296e8e53a03c4d5fb99dd6c118"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.2/objectexplorer-linux-x64.tar.gz"
      sha256 "f0331e69df63a718254698cf50b2c1852256670dbb485cac7ceb1803b14af105"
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
