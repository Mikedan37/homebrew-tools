class Blazeagent < Formula
  desc "Plan, edit and check code changes from a sentence (uses the Anthropic API)"
  homepage "https://github.com/Mikedan37/blaze-releases"

  # Apple Silicon only, macOS 15 or later (the binaries are built for it); other Macs get a clear message.
  depends_on arch: :arm64
  depends_on macos: :sequoia

  # A top-level url, not on_macos/on_arm blocks: a brew running under Rosetta (an Intel terminal) skipped the arm block and
  # failed with "formula requires at least a URL" before it could say anything useful. With a plain url the formula always
  # loads, and `depends_on arch: :arm64` above gives the real reason on an Intel Mac.
  url "https://github.com/Mikedan37/blaze-releases/releases/download/v0.2.8/blaze-0.2.8-arm64-macos.tar.gz"
  sha256 "c8ac843632f7d96d580fa1d1a5b8c1a09a5cb474a001b303fc97bc18cf10576e"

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
    assert_match "blaze", shell_output("#{bin}/blaze --version 2>&1")
  end
end
