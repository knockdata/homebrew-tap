# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.5 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.5"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.5/objectexplorer-mac-arm64.tar.gz"
      sha256 "cc6168491696262e0132aa521a1cb40f2f3a0445182317b613f16ad95cf7dcfb"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.5/objectexplorer-mac-x64.tar.gz"
      sha256 "bf6c9ce65194e7d9ab40ab06660654172e71b7910737106ff9c1ea70e9fccc6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.5/objectexplorer-linux-arm64.tar.gz"
      sha256 "47fc1ab093656b0c37bff94cb1ff93d862b75ab0c7c9877286c0dbc450b2a7b9"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.5/objectexplorer-linux-x64.tar.gz"
      sha256 "678d18bb1cceaebb4e7bdec6d89ecd036bce8058b6223ae79467cbe75f6c1596"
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
