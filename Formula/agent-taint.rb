class AgentTaint < Formula
  desc "Deterministic <5ms Rust session taint-tracking guard for AI coding agents"
  homepage "https://taintd.dev"
  version "0.3.10"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.10/agent-taint-v0.3.10-aarch64-apple-darwin.tar.gz"
      sha256 "5958c7d32bcea2062a07bdf513ab62d02d19ddd13b7300212374fe4abe577d0f"
    end
    on_intel do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.10/agent-taint-v0.3.10-x86_64-apple-darwin.tar.gz"
      sha256 "6b0a35719d3d1b03aba4f59afc150199689cef87b0b5b9f9f5dad317f5aa8c94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.10/agent-taint-v0.3.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "55e43e530ec83add7adf00d3d7294fd07b8326db0d01b3c3c7384b99bebd66e2"
    end
    on_intel do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.10/agent-taint-v0.3.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f45a0914e8f26e1259bacad391af6310797a37fdfde9d1535145cf5d97c9d82f"
    end
  end

  def install
    bin.install "agent-taint"
  end

  test do
    assert_match "agent-taint", shell_output("#{bin}/agent-taint --version")
  end
end
