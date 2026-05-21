# Nova AI Framework

<p align="center">
  <img src="assets/logo.svg" width="120" alt="Nova Logo">
</p>

<p align="center">
  <strong>Unified Intelligence Layer for Multi-Agent Systems</strong>
</p>

<p align="center">
  <a href="#"><img src="https://img.shields.io/badge/version-0.1.0-blue?style=flat-square" alt="Version"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache%202.0-green?style=flat-square" alt="License"></a>
  <a href="#"><img src="https://img.shields.io/badge/frameworks-5-cyan?style=flat-square" alt="5 Frameworks"></a>
  <a href="#"><img src="https://img.shields.io/badge/ai-nvidia-76B900?style=flat-square" alt="NVIDIA"></a>
</p>

---

**Nova** merges five battle-tested AI agent frameworks — OpenClaw, Hermes, OpenDesign, OpenClaude, and NemoClaw — into a single command-and-control layer. Route tasks, spawn autonomous agents, generate designs, and secure execution — all from one CLI.

## Architecture

```
┌─────────────────────────────────────────┐
│         Nova AI Framework               │
│  ┌─────────────────────────────────┐   │
│  │         Nova Core               │   │
│  │   (OpenClaw — Orchestrator)     │   │
│  └──────┬──────┬──────┬────────────┘   │
│         │      │      │                 │
│    ┌────┘  ┌───┘   ┌──┘                │
│    ▼       ▼       ▼                    │
│  Agents  Design  Claude  Secure         │
│  (Hermes)(ODesign)(OClaude)(NemoClaw)  │
└─────────────────────────────────────────┘
```

## Components

| Nova Name | Framework | Role |
|---|---|---|
| **Nova Core** | OpenClaw | Orchestration, messaging, tool routing |
| **Nova Agents** | Hermes | Autonomous agents, web automation, 27+ skills |
| **Nova Design** | OpenDesign | Design systems, UI kits, prototypes, decks |
| **Nova Claude** | OpenClaude | Secondary agent for parallel/fallback tasks |
| **Nova Secure** | NemoClaw | Sandbox isolation, policy enforcement |

## Quick Start

```bash
# Clone the repo
git clone https://github.com/nova-ai-framework/nova.git
cd nova

# Install (auto-detects your OS)
./install.sh

# Check status
bin/nova status

# Route a task
bin/nova route agents "Research competitor pricing"
```

## CLI Reference

```bash
nova status              # Check all framework statuses
nova list                # List frameworks with versions
nova route <fw> <task>   # Route a task to a framework
nova help                # Show help
```

### Routing Examples

```bash
# Design work → Nova Design (OpenDesign)
nova route design "Create a brand system for my startup"

# Web automation → Nova Agents (Hermes)
nova route agents "Scrape competitor landing pages for pricing info"

# General coding → Nova Core (handled inline)
nova route core "Explain how Docker networking works"

# High-volume parallel → Nova Claude (OpenClaude)
nova route claude "Analyze these 100 customer reviews"

# Sandboxed execution → Nova Secure (NemoClaw)
nova route secure "Run this script in an isolated sandbox"
```

## Requirements

- Linux, macOS (Apple Silicon), or WSL2
- Node.js 22+
- Docker (for NemoClaw sandbox)
- NVIDIA API key (for inference) — or any OpenAI-compatible endpoint

## Prerequisites

Each framework has its own install path. The `install.sh` script checks for existing installations. If a framework isn't found, it'll guide you through setup:

- **Nova Core (OpenClaw):** `npm install -g openclaw`
- **Nova Agents (Hermes):** `pip install hermes-agent` or use the binary
- **Nova Design (OpenDesign):** Clone from [github.com/nova-ai-framework/opendesign](https://github.com/nova-ai-framework/opendesign)
- **Nova Claude (OpenClaude):** `npm install -g openclaude`
- **Nova Secure (NemoClaw):** `npm install -g nemoclaw`

## Documentation

- [Architecture Overview](docs/architecture.md)
- [Quick Start Guide](docs/quickstart.md)
- [CLI Reference](docs/CLI.md)

## Development

```bash
# Test the CLI
./bin/nova status

# View the landing page locally
python3 -m http.server 8080
# → http://localhost:8080
```

## License

Apache 2.0 — see [LICENSE](LICENSE).