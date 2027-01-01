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
  version "2.1.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-darwin-arm64.tar.gz"
      sha256 "a7b1e21b1e4c03463661f491f0e1dbe2feff2e2dcd4bab9188ceacf1433e754f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-linux-aarch64.tar.gz"
      sha256 "f71f643be4708d57da9fba6e82a2ee35afea1b79d8cc0a8e03a55cec70a674d7"
    end
    on_intel do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-linux-x86_64.tar.gz"
      sha256 "548dcdd5983408e5d8ca1c4d196834fe901773639cf4b8e0ed63e8fb1b484343"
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
