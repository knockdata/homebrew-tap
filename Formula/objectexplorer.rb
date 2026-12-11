# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.14 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.14"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.14/objectexplorer-mac-arm64.tar.gz"
      sha256 "62fee2baf830677ed9909792ab5ff8728ab3cfb99937bca8aabf24cd6582672e"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.14/objectexplorer-mac-x64.tar.gz"
      sha256 "e19dd7304accedf17b287b8d48a558ecce9097011df9feffb97b4085ba62e3e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.14/objectexplorer-linux-arm64.tar.gz"
      sha256 "d9ad12ab5abb6e6e64f9c129ad32ce8fc01ee189807594978eece78061a9a787"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.14/objectexplorer-linux-x64.tar.gz"
      sha256 "8efaca412319cee891ffce584a3c3248dc529ac80d627767ec2315f55e508d88"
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
