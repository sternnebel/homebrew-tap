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
  version "0.4.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-darwin-arm64.tar.gz"
      sha256 "835470abf3db5e0d39638118615deb6a5413e4fce3f18d9f5ec326f7028c748c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-linux-aarch64.tar.gz"
      sha256 "ac5e47b7931a57d8614ad8a9493122d20f9ebbe17fab642f71e0bf60fed1d6d5"
    end
    on_intel do
      url "https://github.com/sternnebel/velarun-releases/releases/download/v#{version}/velarun-#{version}-linux-x86_64.tar.gz"
      sha256 "fde9e218b038a39ac823b1d6e21f050cbaae60b8ca7cb6e62441a4f3b3805da7"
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
