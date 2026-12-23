# Future AGI Homebrew Tap

Official Homebrew tap for Future AGI open-source tools (Apache-2.0):

- **[Omega](https://github.com/future-agi/omega)** — open-source framework for long-running, proactive, autonomous AI agents and agent teams.
- **[TrajectDB](https://github.com/future-agi/trajectdb)** — single-binary Rust database for AI agent trajectories, OLAP, full-text & vector search, and PostgreSQL CDC.

## Install

```bash
# TrajectDB (Apple Silicon macOS & Linux amd64/arm64)
brew install future-agi/tap/trajectdb

# Omega CLI
brew install future-agi/tap/omega
```

Or tap once and install:

```bash
brew tap future-agi/tap
brew install trajectdb
brew install omega
```

## Upgrade

```bash
brew update && brew upgrade trajectdb omega
```

## Get Started

### TrajectDB

```bash
trajectdb --version
trajectdb quickstart   # pre-seeded demo + Observatory UI on http://127.0.0.1:4318/ui
```

### Omega

```bash
omega --version
omega setup      # connect a model provider
omega chat       # launch the interactive terminal chat experience
omega dev        # open local Omega Studio
```

## License

Apache-2.0 — see [LICENSE](LICENSE).
