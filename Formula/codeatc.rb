# Homebrew formula for CodeATC, as a template. On each release, scripts/homebrew-formula.sh sets the version and
# replaces each REPLACE_WITH_SHA256_* value with the archive's sha256 from the release's checksums.txt, and the
# release workflow commits the result to the owner's homebrew-tap, as Formula/codeatc.rb
# (docs/specs/versioning.md). Installed from this file as it is, each placeholder makes the install fail, which
# is the point: an unfilled formula cannot install an unchecked archive.
class Codeatc < Formula
  desc "Supervise Claude Code and Codex sessions from one console"
  homepage "https://codeatc.com"
  version "0.20.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_darwin_arm64.tar.gz"
      sha256 "96cac996a9c7217f9795c0889ea0feae1cdb3683d8002dd4ee392b8c6430682c"
    end
    on_intel do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_darwin_amd64.tar.gz"
      sha256 "741589778e81d62c601fe238431f4a209863dc81fdbd206798f80f3ee04cbcd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_linux_arm64.tar.gz"
      sha256 "d0003eeafab366bc66df033f317d6b5916897285d7b393ff8573f3c6bc08a787"
    end
    on_intel do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_linux_amd64.tar.gz"
      sha256 "f46c1d05c0d60fa9c616e6df5eb5bd319be4becd43a7db61665f44a7dd62280d"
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
