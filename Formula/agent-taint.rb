class AgentTaint < Formula
  desc "Deterministic <5ms Rust session taint-tracking guard for AI coding agents"
  homepage "https://taintd.dev"
  version "0.3.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.4/agent-taint-v0.3.4-aarch64-macos.tar.gz"
      sha256 "9d09073cc4d335491b194a28d6a5abd477582ea7c1e8f96168e6ed8f1bef3d55"
    end
    on_intel do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.4/agent-taint-v0.3.4-x86_64-macos.tar.gz"
      sha256 "7c62724626ce0394c7558bf73e6082246b5ddee55da972c6deb5cca8667c6d48"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/darkobas2/agent-taint/releases/download/v0.3.4/agent-taint-v0.3.4-x86_64-linux.tar.gz"
      sha256 "8100e4ad2a6d80f33a1ff787fd5dd711493ea4e3089f02d2d1748372f50e0e28"
    end
  end

  def install
    bin.install "agent-taint"
  end

  test do
    assert_match "agent-taint", shell_output("#{bin}/agent-taint --version")
  end
end
