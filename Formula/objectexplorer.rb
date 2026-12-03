# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.4 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.4"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.4/objectexplorer-mac-arm64.tar.gz"
      sha256 "73938aaab3cc9f80c0765fda56f4fb90c3009d6b4f8395f849552cf8daa160e8"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.4/objectexplorer-mac-x64.tar.gz"
      sha256 "850abbeae1962a98fb5d969dc249470f866621aa56bc1bb6b57dbc81ce02b134"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.4/objectexplorer-linux-arm64.tar.gz"
      sha256 "5863e78567e46412959195ad364153e057c361c9df467217dfea9e0e9ba7fa02"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.4/objectexplorer-linux-x64.tar.gz"
      sha256 "917407d7a692efa7634b702b8546dc23ba6884542a0cae4f688a2a037153b17a"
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
