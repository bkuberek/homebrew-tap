# Homebrew formula for CodeATC, as a template. On each release, scripts/homebrew-formula.sh sets the version and
# replaces each REPLACE_WITH_SHA256_* value with the archive's sha256 from the release's checksums.txt, and the
# release workflow commits the result to the owner's homebrew-tap, as Formula/codeatc.rb
# (docs/specs/versioning.md). Installed from this file as it is, each placeholder makes the install fail, which
# is the point: an unfilled formula cannot install an unchecked archive.
class Codeatc < Formula
  desc "Supervise Claude Code and Codex sessions from one console"
  homepage "https://codeatc.com"
  version "0.17.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_darwin_arm64.tar.gz"
      sha256 "707f057f9a48da7df23780e8668d6c2f3c01bc6b5563020ac525f907413109ba"
    end
    on_intel do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_darwin_amd64.tar.gz"
      sha256 "159754ce9be372b5b7df870abb5baa34fc6a2ed51cad539454b18dc413907243"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_linux_arm64.tar.gz"
      sha256 "4826a8d6d37c965da293b51d6b26d151c08b031126a7b6d49efc60535cbc8abc"
    end
    on_intel do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_linux_amd64.tar.gz"
      sha256 "93084bce2689a21ebef3c476b71a89b21ccd4dfcec93ee50eda2b27321cc4608"
    end
  end

  depends_on "tmux"

  def install
    bin.install "atc-tower", "atcd", "atc"
    # lab, a symbolic link to atc, kept until v1.0.0 (an install of Lab Console upgrades in place).
    bin.install_symlink "atc" => "lab"
  end

  def caveats
    <<~EOS
      Set CodeATC up on this machine as yourself, not as root:
        atc-tower setup local

      That installs the console and the machine daemon as user services and prints the owner token once.
      After `brew upgrade codeatc`, restart the services so they run the new binaries.
      Homebrew installs and upgrades from this third-party tap once you trust it: brew trust bkuberek/tap
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atc --version")
    assert_match version.to_s, shell_output("#{bin}/atcd --version")
    assert_predicate bin/"lab", :symlink?
  end
end
