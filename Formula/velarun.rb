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
  version "1.0.6"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-darwin-arm64.tar.gz"
      sha256 "0a20e2f1b82fd2cc57617b1bd0f38b21e0eff31a7d2b03de78447562e4a86066"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-linux-aarch64.tar.gz"
      sha256 "5f19fa3a7e2f81c0e6dd972a19765c19687b380f9f62ce06d99473a827e48ed9"
    end
    on_intel do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-linux-x86_64.tar.gz"
      sha256 "79a473ca5844571f9aa53ae06b4f5b1c73a24a363c915134e0980565d50cfe13"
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
