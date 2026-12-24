class Blazeagent < Formula
  desc "Plan, edit and check code changes from a sentence (uses the Anthropic API)"
  homepage "https://github.com/Mikedan37/blaze-releases"

  url "https://github.com/Mikedan37/blaze-releases/releases/download/v0.2.11/blaze-0.2.11-arm64-macos.tar.gz"
  sha256 "6dd86d0d7e77d2371489b9873dbd90aa094555a1fdcf6cb9a82b09b497b339bd"

  # Apple Silicon only, macOS 15 or later (the binaries are built for it); other Macs get a clear message.
  depends_on arch: :arm64
  depends_on macos: :sequoia

  # The url above is top-level, not inside on_macos/on_arm blocks: a brew running under Rosetta (an Intel terminal)
  # skipped the arm block and failed with "formula requires at least a URL" before it could give the real reason.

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
