class Omega < Formula
  desc "Terminal-first AI agent framework, harness, and Studio CLI"
  homepage "https://futureagi.com"
  url "https://github.com/future-agi/omega/releases/download/v1.4.0/omega-cli-1.4.0.tar.gz"
  sha256 "596fa91f024bc0e76ec1d974127765044cc4978e1a4ad78c1a1ac4ac278d280e"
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
    assert_match "1.4.0", shell_output("#{bin}/omega --version")
  end
end
