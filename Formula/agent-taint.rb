class AgentTaint < Formula
  desc "Deterministic <5ms Rust session taint-tracking guard for AI coding agents"
  homepage "https://taintd.dev"
  version "0.3.8"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.8/agent-taint-v0.3.8-aarch64-apple-darwin.tar.gz"
      sha256 "cbe894e756a815aff88312916fc772ed9041e54bd71b7431e72556df8681a1b2"
    end
    on_intel do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.8/agent-taint-v0.3.8-x86_64-apple-darwin.tar.gz"
      sha256 "484d63ddb924fd157881ccecebfef1daccb63f11a618d4df51de5f80ea487aee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.8/agent-taint-v0.3.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b7144ec3f4dc503bd36be430a3c36cb7d26879fc5b37c7ea9312e321f1f53654"
    end
    on_intel do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.8/agent-taint-v0.3.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2cf042f3a6fcd84c7cf740539e25d8ba5c8b007d0f174b9f2bcc1a59787553bd"
    end
  end

  def install
    bin.install "agent-taint"
  end

  test do
    assert_match "agent-taint", shell_output("#{bin}/agent-taint --version")
  end
end
