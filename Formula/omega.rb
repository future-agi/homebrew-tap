class Omega < Formula
  desc "Terminal-first AI agent framework, harness, and Studio CLI"
  homepage "https://futureagi.com"
  url "https://github.com/future-agi/omega/releases/download/v1.0.1/omega-cli-1.0.1.tar.gz"
  sha256 "7c37f149138981329949bf0ca97fcc287f01a9620d07defd7624009d7bb7e3e1"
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
    assert_match "1.0.1", shell_output("#{bin}/omega --version")
  end
end
