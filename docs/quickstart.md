# Quick Start

Get Nova AI Framework running in 5 minutes.

## Prerequisites

- **Node.js 22+** — `node --version`
- **Git** — `git --version`
- **NVIDIA API Key** — sign up at [build.nvidia.com](https://build.nvidia.com)

Optional but recommended:
- **Docker** — for NemoClaw sandbox
- **Python 3.11+** — for Hermes agent

## 1. Install

```bash
# Clone the repo
git clone https://github.com/nova-ai-framework/nova.git
cd nova

# Run the installer
./install.sh
```

The installer checks for existing frameworks and guides you through any missing ones.

## 2. Verify

```bash
bin/nova status
```

You should see all 5 frameworks listed. Missing ones will be marked with ✗ — follow the install prompts to add them.

## 3. Route Your First Task

```bash
# Simple status check
bin/nova status

# Route a design task
bin/nova route design "Create a landing page for my startup"

# Route a research task
bin/nova route agents "Research top 5 competitors in the AI agent space"
```

## 4. View the Landing Page

```bash
# Start a local server
python3 -m http.server 8080

# Open http://localhost:8080 in your browser
```

## What's Next?

- Read the [Architecture Overview](architecture.md) to understand how the components work together
- Check the [CLI Reference](CLI.md) for all available commands
- Browse the OpenClaw skills: `openclaw skills list`

## Troubleshooting

| Problem | Solution |
|---|---|
| `nova: command not found` | Add `$HOME/.local/bin` to your PATH |
| Framework not detected | Run the framework's own installer |
| API errors | Check `NVIDIA_API_KEY` is set |
| NemoClaw fails | Ensure Docker is running |