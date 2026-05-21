# Nova CLI Reference

The `nova` CLI is your unified interface to all five frameworks.

## Commands

### `nova status`

Check the status of all frameworks.

```
$ nova status
✅ Nova Core    · OpenClaw    · v2026.2.26
✅ Nova Agents  · Hermes      · v0.11.0
✅ Nova Design  · OpenDesign  · v0.1.0
✅ Nova Claude  · OpenClaude  · v0.9.2
✅ Nova Secure  · NemoClaw    · v0.0.31
```

### `nova list`

List all frameworks with their versions and underlying binaries.

```
$ nova list
  core    · OpenClaw    · v2026.2.26
  agents  · Hermes      · v0.11.0
  design  · OpenDesign  · v0.1.0
  claude  · OpenClaude  · v0.9.2
  secure  · NemoClaw    · v0.0.31
```

### `nova route <framework> <task>`

Route a task to a specific framework.

| Framework | Routes To | Best For |
|---|---|---|
| `core` | OpenClaw (inline) | Coding, Q&A, file operations |
| `agents` | Hermes | Web automation, research, autonomous tasks |
| `design` | OpenDesign | UI mockups, brand systems, prototypes |
| `claude` | OpenClaude | High-volume parallel, fallback |
| `secure` | NemoClaw | Sandboxed execution, sensitive tasks |

Examples:

```bash
# Design a brand system
nova route design "Create a complete brand system for a fintech startup"

# Scrape competitor data
nova route agents "Scrape the top 10 AI companies' pricing pages"

# Analyze data
nova route agents "Analyze this CSV for trends and anomalies"

# Parallel processing
nova route claude "Analyze all 50 customer feedback comments for sentiment"

# Sandboxed script
nova route secure "Run this Python script in an isolated environment"
```

### `nova help`

Display the help message with all commands and framework descriptions.

## Environment Variables

| Variable | Default | Description |
|---|---|---|
| `NOVA_HOME` | `$HOME/.nova` | Nova config directory |

## Exit Codes

| Code | Meaning |
|---|---|
| 0 | Success |
| 1 | Unknown command or framework |

## Configuration

Nova reads framework paths from the system's PATH. To add missing frameworks:

```bash
# Install a framework
npm install -g openclaw          # Nova Core
npm install -g openclaude        # Nova Claude
npm install -g nemoclaw          # Nova Secure
pip install hermes-agent         # Nova Agents
```