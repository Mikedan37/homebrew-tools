class Blazeagent < Formula
  desc "Plan, edit and check code changes from a sentence (uses the Anthropic API)"
  homepage "https://github.com/Mikedan37/blaze-releases"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/Mikedan37/blaze-releases/releases/download/v0.2.2/blaze-0.2.2-arm64-macos.tar.gz"
      sha256 "4b692975b04abc1ec04dc4d363ff5adcd84d6cc2cc3ec428676596ff0a609251"
    end
  end

  def install
    bin.install "blaze"
    bin.install "blaze-daemon"
  end

  def caveats
    <<~EOS
      First time:
        blaze setup          # asks for your Anthropic API key and starts the background service
        blaze doctor

      Upgrading? The running service keeps the old version until you restart it:
        blaze daemon restart

      Then, in a project:  blaze "Add a subtract function to calc.py"
      Remove the service:  blaze daemon uninstall   (before `brew uninstall blazeagent`)
    EOS
  end

  test do
    assert_match "blaze", shell_output("#{bin}/blaze --version 2>&1", 0)
  end
end
