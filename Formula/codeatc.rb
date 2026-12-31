# Homebrew formula for CodeATC, as a template. On each release, scripts/homebrew-formula.sh sets the version and
# replaces each REPLACE_WITH_SHA256_* value with the archive's sha256 from the release's checksums.txt, and the
# release workflow commits the result to the owner's homebrew-tap, as Formula/codeatc.rb
# (docs/specs/versioning.md). Installed from this file as it is, each placeholder makes the install fail, which
# is the point: an unfilled formula cannot install an unchecked archive.
class Codeatc < Formula
  desc "Supervise Claude Code and Codex sessions from one console"
  homepage "https://codeatc.com"
  version "0.35.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_darwin_arm64.tar.gz"
      sha256 "f170455154c45ceb54e3fed78405f27320df9777a9d54e6c88f9ffcb018b9c12"
    end
    on_intel do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_darwin_amd64.tar.gz"
      sha256 "74c766cfe8a0a0909d50d735d47fd0c464a3385a8180618995a14023c5d37a96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_linux_arm64.tar.gz"
      sha256 "7171c719271910273b9559187ee8fcbdc2a2f231b99a76ed808c945961aa341c"
    end
    on_intel do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_linux_amd64.tar.gz"
      sha256 "79590d2bc2b349220d4699f2e78ad9f2ff0276cce833ad1f8de07e5286d86093"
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
