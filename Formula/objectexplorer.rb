# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.3 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.3/objectexplorer-mac-arm64.tar.gz"
      sha256 "3a6bb5063f8f8eb1b61621f381a3fe6db9125c51e99d94a54eb09daa47b64bc3"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.3/objectexplorer-mac-x64.tar.gz"
      sha256 "cd202d70c0cff8f2c1baab1906a7f354ea240acb4b01d9f586509c199bf5aaf9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.3/objectexplorer-linux-arm64.tar.gz"
      sha256 "5c3f605268c6462a8b9affba7fb50bb81e01b65cec50841ccee17367b45ce09c"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.3/objectexplorer-linux-x64.tar.gz"
      sha256 "ec32c1b1c831771f1a78037a75b263f392fe13b86e0f7612d780d133fdfe66e3"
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
