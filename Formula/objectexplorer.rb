# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.0 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.0/objectexplorer-mac-arm64.tar.gz"
      sha256 "a31b9573269f8d8a27a8a625f83eef8a24ea23ccda19fd9de7708c73c705015b"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.0/objectexplorer-mac-x64.tar.gz"
      sha256 "abef688544bcccafd2574ecbc0679620722bcf3ec23a925057cf7ac80a6295db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.0/objectexplorer-linux-arm64.tar.gz"
      sha256 "a37ff599013411027d0c3399147c730e633d5e1d3e4165af3a52aadd4a7ab5ae"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.0/objectexplorer-linux-x64.tar.gz"
      sha256 "59ca828ea601216d36b6b6be86d40e1d1aafc3bf32b3351aa0794c539e53b578"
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
