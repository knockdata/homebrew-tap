# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.1 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.1/objectexplorer-mac-arm64.tar.gz"
      sha256 "05313fa54e4fb487f471d05d03d11949eb29af5e9c7356473600379c584d4ea9"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.1/objectexplorer-mac-x64.tar.gz"
      sha256 "c0aa03998c144721a6c983d65d2e4e1e7a52fbfa8253a9d421e4be811ca72ff6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.1/objectexplorer-linux-arm64.tar.gz"
      sha256 "8d8fd3116c0733a443d8a4348251bf5845ed37742a22e3a5e7ba661120bece49"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.1/objectexplorer-linux-x64.tar.gz"
      sha256 "39afaacaf60dae045e5111ca384989eb3ab384afe04052e25c5f7319b7f97b49"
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
