class Trajectdb < Formula
  desc "Single-binary Rust database for AI agent trajectories, OLAP, search & vector"
  homepage "https://future-agi.github.io/trajectdb/"
  version "1.13.2"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/future-agi/trajectdb/releases/download/v1.13.2/trajectdb-v1.13.2-darwin-arm64.tar.gz"
    sha256 "d3ec12d6ebae2654bf2c557456105f085329b19516d33526dc4285bf93a57627"
  end

  on_linux do
    on_arm do
      url "https://github.com/future-agi/trajectdb/releases/download/v1.13.2/trajectdb-v1.13.2-linux-arm64.tar.gz"
      sha256 "a147f7b670df5033caed0ec60b83a3a9a0cc0c190b0313a823e3a7219a429eae"
    end
    on_intel do
      url "https://github.com/future-agi/trajectdb/releases/download/v1.13.2/trajectdb-v1.13.2-linux-amd64.tar.gz"
      sha256 "2b89c3034da6c63c3cde4884ce6e7c863f96dbba0d00267440dafdaaac005b02"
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
    assert_equal "trajectdb 1.13.2", shell_output("#{bin}/trajectdb --version").strip
  end
end
