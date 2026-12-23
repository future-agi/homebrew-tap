class Omega < Formula
  desc "Terminal-first AI agent framework, harness, and Studio CLI"
  homepage "https://docs.futureagi.com/docs/omega/"
  url "https://github.com/future-agi/omega/releases/download/v1.9.0/omega-cli-1.9.0.tar.gz"
  sha256 "3ad07ccf76683250f51c81fd25a1751ee551a4694fa1132a6aaa7867debb9c2c"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/future-agi/omega/releases/download/v1.9.0"
    sha256 cellar: :any_skip_relocation, all: "4e0521b0d17f6f94f4f594be6d918814e27615bc41a8215c39db388978a270b7"
  end

  depends_on "node"

  def install
    libexec.install Dir["*"]
    node_bin = Formula["node"].opt_bin/"node"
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
    assert_match "1.9.0", shell_output("#{bin}/omega --version")
  end
end
