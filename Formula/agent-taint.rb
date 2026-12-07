class AgentTaint < Formula
  desc "Deterministic <5ms Rust session taint-tracking guard for AI coding agents"
  homepage "https://taintd.dev"
  version "0.3.9"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.9/agent-taint-v0.3.9-aarch64-apple-darwin.tar.gz"
      sha256 "b2cd75f5e64c560a398b5dea60c3105c7a90ebeb624ee5421ae50b9f3b3cc4a8"
    end
    on_intel do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.9/agent-taint-v0.3.9-x86_64-apple-darwin.tar.gz"
      sha256 "6fa222941851cec72bf4d140f11e6d9248f667457e4acd42aff50443dde89250"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.9/agent-taint-v0.3.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1fe093bafcb2ac37462239e2e732998782d919d1e94e6d11da4f4841e805ec8c"
    end
    on_intel do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.9/agent-taint-v0.3.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab2da3df79303d80e50227de2b2e930a235ab88a1d44951c79f12caaf08aa6f1"
    end
  end

  def install
    bin.install "agent-taint"
  end

  test do
    assert_match "agent-taint", shell_output("#{bin}/agent-taint --version")
  end
end
