class Omega < Formula
  desc "Terminal-first AI agent framework, harness, and Studio CLI"
  homepage "https://docs.futureagi.com/docs/omega/"
  url "https://github.com/future-agi/omega/releases/download/v1.9.3/omega-cli-1.9.3.tar.gz"
  sha256 "21478f8a249efff19cb864b8cc66fafa30588f707a7789be6f6524169123330a"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/future-agi/omega/releases/download/v1.9.3"
    sha256 cellar: :any_skip_relocation, all: "7d77da0ee9c4c55f66d88c47448d9556aec0f2fbdaedfc855327cfce0d7902d6"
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
    assert_match "1.9.3", shell_output("#{bin}/omega --version")
  end
end
