# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.6 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.6"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.6/objectexplorer-mac-arm64.tar.gz"
      sha256 "938e4cc1595b6100a9f9c5530e7247e5737c95baa4a6a6423046a721487e92bf"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.6/objectexplorer-mac-x64.tar.gz"
      sha256 "a7816d76c9dbb5fc0cef70c66d20b0ecb0e8a5810b5b75941d84454d4efdf80a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.6/objectexplorer-linux-arm64.tar.gz"
      sha256 "2c9a17201e9f7dd52dd962a212e65bc9d4a4e0aa6732ad3e7c499538cd0355b8"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.6/objectexplorer-linux-x64.tar.gz"
      sha256 "f3558363137b946d6df1c3472b835a9c13fb5ff6500b9f5d6610a8aceda1b901"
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
