class Omega < Formula
  desc "Terminal-first AI agent framework, harness, and Studio CLI"
  homepage "https://futureagi.com"
  url "https://github.com/future-agi/omega/releases/download/v1.0.0/omega-cli-1.0.0.tar.gz"
  sha256 "47f57ffd712658a8f33951a80b565456a064178903a58adae149ad436e65a2dc"
  license "Apache-2.0"

  depends_on "node@22"

  def install
    libexec.install Dir["*"]
    node_bin = Formula["node@22"].opt_bin/"node"
    entry = [
      libexec/"package/omega-launch.cjs",
      libexec/"omega-launch.cjs",
      libexec/"package/omega.mjs",
      libexec/"omega.mjs",
    ].find(&:exist?)
    odie "Omega CLI launcher not found in #{libexec}" unless entry

    (bin/"omega").write <<~SH
      #!/bin/bash
      exec "#{node_bin}" "#{entry}" "$@"
    SH
    chmod 0755, bin/"omega"
  end

  test do
    assert_match "1.0.0", shell_output("#{bin}/omega --version")
  end
end
