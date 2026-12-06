# Homebrew formula for objectexplorer's binary: the server
# and command line, macOS and Linux. tools/create-release.sh fills 1.0.7 and the
# sha256 of each release tarball. `brew install knockdata/tap/objectexplorer`
class Objectexplorer < Formula
  desc "The VSCode for Cloud Storage: explore, analyze and search files and buckets"
  homepage "https://objectexplorer.com"
  version "1.0.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.7/objectexplorer-mac-arm64.tar.gz"
      sha256 "8aa2390fbb2b7197211ce5390c8bdee9a421a11743a0bc065a23ad96595c1f35"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.7/objectexplorer-mac-x64.tar.gz"
      sha256 "220143f1814dd7b889f169125e177a94ee49d864ecc2e24b4a8d5c4e53a62472"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.7/objectexplorer-linux-arm64.tar.gz"
      sha256 "737f506fc45d96574abae732d6a23a72fe6456cfc5387dec88f89bb5c5635df6"
    end
    on_intel do
      url "https://github.com/knockdata/objectexplorer/releases/download/v1.0.7/objectexplorer-linux-x64.tar.gz"
      sha256 "b66863068b126041b6e668100fa26e5109e79fded670f3e9ec04bbbd2224c1c7"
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
