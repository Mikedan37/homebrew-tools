class Blazeagent < Formula
  desc "Plan, edit and check code changes from a sentence (uses the Anthropic API)"
  homepage "https://github.com/Mikedan37/blaze-releases"
  version "0.2.3"

  on_macos do
    on_arm do
      url "https://github.com/Mikedan37/blaze-releases/releases/download/v0.2.3/blaze-0.2.3-arm64-macos.tar.gz"
      sha256 "2c3c709c2fb5569ef6643b169d2790c017c5a249f472d6d77cf9ee29a4f118f1"
    end
  end

  def install
    bin.install "blaze"
    bin.install "blaze-daemon"
    doc.install "THIRD_PARTY_NOTICES.txt", "PROVENANCE.txt"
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
