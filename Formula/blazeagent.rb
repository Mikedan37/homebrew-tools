class Blazeagent < Formula
  desc "Coding agent for the terminal that checks its work (uses the Anthropic API)"
  homepage "https://github.com/Mikedan37/blaze-releases"

  url "https://github.com/Mikedan37/blaze-releases/releases/download/v0.2.12/blaze-0.2.12-arm64-macos.tar.gz"
  sha256 "d75643f7f30eda32f34e4044d8f9120d4ac129958b64a4ec0a67c96733a19a72"

  # Apple Silicon only, macOS 15 or later (the binaries are built for it); other Macs get a clear message.
  depends_on arch: :arm64
  depends_on macos: :sequoia

  # Two other formulae install an executable named `blaze`: Homebrew core's blazeblogger, and the
  # Rust build system in the indexable-inc tap. Declared so Homebrew explains the clash instead of failing to link.
  conflicts_with "blazeblogger", because: "both install a `blaze` executable"
  conflicts_with "indexable-inc/tap/blaze", because: "both install a `blaze` executable"

  # The url above is top-level, not inside on_macos/on_arm blocks: a brew running under Rosetta (an Intel terminal)
  # skipped the arm block and failed with "formula requires at least a URL" before it could give the real reason.

  def install
    bin.install "blaze"
    bin.install "blaze-daemon"
    doc.install "THIRD_PARTY_NOTICES.txt", "PROVENANCE.txt"
    # The same program under its unique name, for a Mac where another tool owns the name `blaze`.
    bin.install_symlink bin/"blaze" => "blazeagent"
    # Shell completions from the command's own generator (bash, zsh, fish).
    generate_completions_from_executable(bin/"blaze", "--generate-completion-script")
  end

  def caveats
    <<~EOS
      First time:
        blaze setup          # asks for your Anthropic API key and starts the background service
        blaze doctor

      After an upgrade, restart the background service so it runs the new version:
        blaze daemon restart

      Then, in a git repository with at least one commit:
        blaze "Add a subtract function to calc.py and a test for it"
        blaze diff           # review, then: blaze approve   (or: blaze undo)

      A result is called verified only when a build and tests that cover the change passed.
      The command is also installed as `blazeagent`, in case another tool named blaze is on your PATH.
      Remove the service:  blaze daemon uninstall   (before `brew uninstall blazeagent`)
    EOS
  end

  test do
    assert_match "blaze", shell_output("#{bin}/blaze --version 2>&1")
  end
end
