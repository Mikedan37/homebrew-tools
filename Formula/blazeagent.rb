class Blazeagent < Formula
  desc "Local-first AI coding agent with deterministic routing"
  homepage "https://github.com/Mikedan37/blaze-releases"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/Mikedan37/blaze-releases/releases/download/v0.2.1/blaze-0.2.1-arm64-macos.tar.gz"
      sha256 "eecccd5424c1fc98d6f180b720eec079399153f41e2869eb3861490c6b021ff7"
    end
  end

  def install
    bin.install "blaze"
    bin.install "blaze-daemon"
  end

  def caveats
    <<~EOS
      Blaze calls the Anthropic API. Save your key, then install and start the service:
        mkdir -p ~/.blaze
        printf 'anthropic_api_key=%s\\n' "YOUR_KEY" > ~/.blaze/credentials
        chmod 600 ~/.blaze/credentials
        blaze daemon install && blaze daemon start
        blaze doctor

      First task: blaze "Create hello.txt with hello world"
    EOS
  end

  test do
    assert_match "blaze", shell_output("#{bin}/blaze --version 2>&1", 0)
  end
end
