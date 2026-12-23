class Blazeagent < Formula
  desc "Local-first AI coding agent with deterministic routing"
  homepage "https://github.com/Mikedan37/blaze-releases"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/Mikedan37/blaze-releases/releases/download/v0.2.0/blaze-0.2.0-arm64-macos.tar.gz"
      sha256 "7142c3f301c1a33e087f0a5ce07c4e641ce6103e58a7913953ad35ac7f2225fb"
    end
  end

  def install
    bin.install "blaze"
    bin.install "blaze-daemon"
    bin.install "com.blaze.agentdaemon.plist"
    bin.install "blaze-post-install.sh"
  end

  def post_install
    system "#{bin}/blaze-post-install.sh"
  end

  def caveats
    <<~EOS
      Blaze calls the Anthropic API. Save your key, then restart the service:
        mkdir -p ~/.blaze
        printf 'anthropic_api_key=%s\\n' "YOUR_KEY" > ~/.blaze/credentials
        chmod 600 ~/.blaze/credentials
        blaze daemon restart
        blaze doctor

      The Blaze daemon runs in the background via launchd.
      First task: blaze "Create hello.txt with hello world"
    EOS
  end

  test do
    assert_match "blaze", shell_output("#{bin}/blaze --version 2>&1", 0)
  end
end
