# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.13 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.13"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.13/objectexplorer-mac-arm64.tar.gz"
      sha256 "c77924e582d935c48fbe65d412e641136c468f0ac57b5f12e36be95a9d012d7b"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.13/objectexplorer-mac-x64.tar.gz"
      sha256 "94f7302fc4e8320bf7fbfd2ea09c82ea978432c8e02f0e42d1a5e34d5194ddd4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.13/objectexplorer-linux-arm64.tar.gz"
      sha256 "ee2485b9ace7555d91b0156577e55f37dc5cf1d223786ca99d4e306a22992b95"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.13/objectexplorer-linux-x64.tar.gz"
      sha256 "d6b70907600a557763061c92f1d411c9cc0b99c33cf49bcd20b11f4552b605b7"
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
