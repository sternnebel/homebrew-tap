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
  version "0.2.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-darwin-arm64.tar.gz"
      sha256 "a651f1b1eaab3eea30d369432b8a6c7d596aa0b268bbfce2c6061c20d622b8a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-linux-aarch64.tar.gz"
      sha256 "31373ddb699d464454b48d8209d9199306d0b49db7eb7adaf123ea2c96f850de"
    end
    on_intel do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-linux-x86_64.tar.gz"
      sha256 "9308440dda038c1844b6ad585a6ca9f5c90f16445ed53b9e6ec7dcca065e120c"
    end
  end

  depends_on "gh"
  depends_on "git"

  def install
    bin.install "velarun"
    bin.install_symlink "velarun" => "work-autopilot"
    bin.install_symlink "velarun" => "autopilot"
  end

  def caveats
    <<~EOS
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
