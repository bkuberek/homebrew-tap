# Homebrew formula for CodeATC, as a template. On each release, scripts/homebrew-formula.sh sets the version and
# replaces each REPLACE_WITH_SHA256_* value with the archive's sha256 from the release's checksums.txt, and the
# release workflow commits the result to the owner's homebrew-tap, as Formula/codeatc.rb
# (docs/specs/versioning.md). Installed from this file as it is, each placeholder makes the install fail, which
# is the point: an unfilled formula cannot install an unchecked archive.
class Codeatc < Formula
  desc "Supervise Claude Code and Codex sessions from one console"
  homepage "https://codeatc.com"
  version "0.36.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_darwin_arm64.tar.gz"
      sha256 "78ef98a0eec210105fe6508ebdd3df18990197b43a8aaa9825897216046f10a8"
    end
    on_intel do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_darwin_amd64.tar.gz"
      sha256 "a70951427d3ed1ed76a2f831a934218e02ca6d818f673b6f454e8c9d2f59ef98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_linux_arm64.tar.gz"
      sha256 "749b7b45d63c73a109d91833671f9707c839ae27caa6ebcdf1844ebc969bafd9"
    end
    on_intel do
      url "https://github.com/bkuberek/codeatc/releases/download/v#{version}/codeatc_#{version}_linux_amd64.tar.gz"
      sha256 "cca2b9bcb2f0cde4094437aa7d342018e8ecf5ea30c3ee3cbae6869cbf9c72d8"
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
