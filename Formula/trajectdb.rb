class Trajectdb < Formula
  desc "Single-binary Rust database for AI agent trajectories, OLAP, search & vector"
  homepage "https://future-agi.github.io/trajectdb/"
  version "1.12.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/future-agi/trajectdb/releases/download/v1.12.0/trajectdb-v1.12.0-darwin-arm64.tar.gz"
    sha256 "492ffeede40cdafde3385adcb7831be2cdbd55a1d3d768426e5e1c7878a4586e"
  end

  on_linux do
    on_arm do
      url "https://github.com/future-agi/trajectdb/releases/download/v1.12.0/trajectdb-v1.12.0-linux-arm64.tar.gz"
      sha256 "f4ae583b56bcfc0eb3b1786f9a3d13b9ff0ab816468575e6c782b7c367221e22"
    end
    on_intel do
      url "https://github.com/future-agi/trajectdb/releases/download/v1.12.0/trajectdb-v1.12.0-linux-amd64.tar.gz"
      sha256 "e7ba1e628add53450616b94f78d1e763bd42b2c7a728671a87030e819aedda61"
    end
  end

  def install
    bin.install "trajectdb"
  end

  def caveats
    <<~EOS
      Quick start (pre-seeded demo + Observatory Web UI on http://127.0.0.1:4318/ui):
        trajectdb quickstart

      Full multi-protocol server (HTTP :4318, OTLP/Flight gRPC :4317, PGwire :5432, ClickHouse TCP :9000):
        trajectdb serve --data ./tdb_data --bind 127.0.0.1:4318 --grpc-bind 127.0.0.1:4317 --pg-bind 127.0.0.1:5432 --clickhouse-tcp-port 9000
    EOS
  end

  test do
    assert_equal "trajectdb 1.12.0", shell_output("#{bin}/trajectdb --version").strip
  end
end
