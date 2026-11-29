# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 0.9.49 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "0.9.49"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v0.9.49/objectexplorer-mac-arm64.tar.gz"
      sha256 "a76bb41659cb6dfdeb1dfed596c1fd843657a595400c358fd901f9f4bf8c3036"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v0.9.49/objectexplorer-mac-x64.tar.gz"
      sha256 "4fe41f03e00fbc3ed2d61832f7f4fbb686a9b4b1417966c00bd1de527c9837fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v0.9.49/objectexplorer-linux-arm64.tar.gz"
      sha256 "f93b8649580ad73b92ce0e21ec2f62e1a3183105e4a201ad7299cd7ca91cf1e8"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v0.9.49/objectexplorer-linux-x64.tar.gz"
      sha256 "9db9b835cccb466e276ca66674285c7a88c98286af16abfd3515f85940bd856a"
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
