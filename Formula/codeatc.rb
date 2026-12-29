# Homebrew formula for CodeATC, as a template. On each release, scripts/homebrew-formula.sh sets the version and
# replaces each REPLACE_WITH_SHA256_* value with the archive's sha256 from the release's checksums.txt, and the
# release workflow commits the result to the owner's homebrew-tap, as Formula/codeatc.rb
# (docs/specs/versioning.md). Installed from this file as it is, each placeholder makes the install fail, which
# is the point: an unfilled formula cannot install an unchecked archive.
class Codeatc < Formula
  desc "Supervise Claude Code and Codex sessions from one console"
  homepage "https://codeatc.com"
  version "0.27.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_darwin_arm64.tar.gz"
      sha256 "35d1f1b1728fda2a71eaee2fd3ddb2f20118fe27b40fd3626d094f5b4cc787d4"
    end
    on_intel do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_darwin_amd64.tar.gz"
      sha256 "170515e4651fc6c997ce1990b3dd1fe650f6d162e12ba32d317fc8ac52fe8bbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_linux_arm64.tar.gz"
      sha256 "78a741ccae28cdd8e8ef2b5c8f67ed69f06c0eaa8b5a92f87271091b7a121f16"
    end
    on_intel do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_linux_amd64.tar.gz"
      sha256 "521cdacf18e664c0c5ed6701d39f4583f0e7065a9ca1d328a41acaeb42990570"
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
