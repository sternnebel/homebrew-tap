# Homebrew formula for prebuilt native VelaRun binaries.
# Host in a dedicated public tap repo: github.com/sternnebel/homebrew-tap/Formula/velarun.rb
# End users install with:
#   brew install sternnebel/tap/velarun
#
# No source code or Python installation is required on the customer's machine.
# Build release binaries from your private repo with: packaging/build-binary.sh
class Velarun < Formula
  desc "Local-first flight deck for reviewed, CI-green pull requests (Claude & Codex)"
  homepage "https://velarun.sternnebel.com"
  version "1.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-darwin-arm64.tar.gz"
      sha256 "2248bc200bd37113e556231eaf5a3a115df5894d23122101b12b95a60efd73ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-linux-aarch64.tar.gz"
      sha256 "b886e743466d3e5027eba7510c982fc87f2059a662df43f95fd26b94e6a81959"
    end
    on_intel do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-linux-x86_64.tar.gz"
      sha256 "3367daad8e2b3ab53b564f3719667232c9eeda11ba417cd7759e4d00124cf387"
    end
  end

  depends_on "gh"
  depends_on "git"
  depends_on "gitleaks"
  depends_on "jq"

  def install
    bin.install "velarun"
    bin.install_symlink "velarun" => "work-autopilot"
    bin.install_symlink "velarun" => "autopilot"
  end

  def caveats
    <<~EOS
      Install revmux (required for automated review loops) if not already installed:
        brew install --cask umputun/apps/revmux

      Run the interactive setup wizard to check CLIs and connect your first repo:
        velarun setup --interactive

      Launch the local Flight Deck dashboard (starts in the background):
        velarun dashboard --open

      Activate a Pro license key anytime:
        velarun license activate <YOUR-LICENSE-KEY>
    EOS
  end

  test do
    assert_match "velarun", shell_output("#{bin}/velarun --version")
  end
end
