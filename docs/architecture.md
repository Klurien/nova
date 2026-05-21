# Architecture

## Overview

Nova AI Framework is a unified orchestration layer that merges five independent AI agent frameworks into one command-and-control system. Each framework retains its specialized capabilities while Nova provides routing, coordination, and a unified interface.

## System Architecture

```
┌────────────────────────────────────────────────────────────┐
│                     User / Human                           │
│                (Web / CLI / Chat)                          │
└─────────────────────────┬──────────────────────────────────┘
                          │
                          ▼
┌────────────────────────────────────────────────────────────┐
│                    Nova Orchestrator                        │
│                     (Nova Core)                             │
│                         │                                    │
│  ┌──────────────────────┼──────────────────────────┐       │
│  │  Task Router         │   Status Monitor          │       │
│  │  Skill System        │   CLI Interface           │       │
│  └──────────────────────┼──────────────────────────┘       │
└─────────────────────────┬──────────────────────────────────┘
                          │
        ┌─────────────────┼─────────────────┐
        │                 │                  │
        ▼                 ▼                  ▼
┌──────────────┐  ┌──────────────┐  ┌──────────────┐
│  Nova Agents │  │ Nova Design  │  │ Nova Claude  │
│   (Hermes)   │  │ (OpenDesign) │  │ (OpenClaude) │
│              │  │              │  │              │
│ • Autonomous │  │ • UI Kits    │  │ • Secondary  │
│ • Web Auto   │  │ • Brands     │  │ • Parallel   │
│ • 27 Skills  │  │ • Prototypes │  │ • Fallback   │
└──────┬───────┘  └──────┬───────┘  └──────┬───────┘
       │                 │                  │
       └─────────────────┼──────────────────┘
                         │
                         ▼
              ┌──────────────────────┐
              │   Nova Secure        │
              │   (NemoClaw)         │
              │                      │
              │  ┌────────────────┐  │
              │  │ OpenShell      │  │
              │  │ Sandbox        │  │
              │  │ Container ISO  │  │
              │  └────────────────┘  │
              └──────────────────────┘
```

## Component Details

### Nova Core (OpenClaw)

The central orchestrator. OpenClaw is a messaging gateway and tool-routing framework that manages agent sessions, skills, and channel integrations (Telegram, Discord, WhatsApp, Signal, etc.).

- **Role:** Task routing, message handling, session management
- **Skills:** 40+ skills including web search, file operations, image analysis
- **Inference:** NVIDIA API (primary), OpenRouter (fallback)
- **Sessions:** Main agent + sub-agents for parallel work

### Nova Agents (Hermes)

Hermes is an autonomous agent framework with 27+ specialized skills. It handles tasks that require independent operation, web interaction, and domain-specific tooling.

- **Role:** Autonomous workflows, web automation, domain tasks
- **Key Skills:** `web-automation` (anti-detection), `autonomous-ai-agents`, `research`, `security`, `data-science`, `devops`, `social-media`, `media`
- **Inference:** NVIDIA Qwen 3 Coder 480B (default), DeepSeek V4 (fallback)

### Nova Design (OpenDesign)

OpenDesign turns AI coding agents into designers with taste, opinions, and discipline. HTML is the output medium.

- **Role:** Design generation, brand systems, prototypes
- **Key Skills:** `create-design-system`, `wireframe`, `interactive-prototype`, `make-a-deck`, `frontend-design`
- **Output:** HTML mockups, CSS tokens, design systems

### Nova Claude (OpenClaude)

OpenClaude is Anthropic's Claude Code packaged as a CLI agent. Used as a secondary agent for high-volume parallel tasks or when a different model is preferred.

- **Role:** Secondary agent, parallel execution, fallback
- **Inference:** Claude models (Sonnet 4+, Opus)
- **Use Cases:** Batch analysis, alternative reasoning, redundancy

### Nova Secure (NemoClaw)

NemoClaw is NVIDIA's reference stack for running OpenClaw in OpenShell — a container-isolated sandbox with policy enforcement.

- **Role:** Security isolation, safe execution, policy enforcement
- **Features:** Container sandbox, filesystem policies, network policies, safe inference routing
- **Default Model:** NVIDIA Nemotron 3 Super 120B

## Task Routing

Tasks are routed based on type:

| Task Type | Route | Rationale |
|---|---|---|
| Web automation / scraping | Nova Agents (Hermes) | Anti-detection, stealth |
| Design / UI / Brand | Nova Design (OpenDesign) | Dedicated design skills |
| General coding / Q&A | Nova Core (inline) | Fastest path |
| High-volume parallel | Nova Claude | Separate session, no context bleed |
| Sandboxed / sensitive | Nova Secure (NemoClaw) | Container isolation |
| Research / data analysis | Nova Agents (Hermes) | Research + data-science skills |

## Inference

All frameworks share the same NVIDIA API key. Fallback goes through OpenRouter.

```
Primary:   NVIDIA API → https://integrate.api.nvidia.com/v1
Fallback:  OpenRouter  → https://openrouter.ai/api/v1
```

## Network Flow

```
User → Nova CLI → Task Router → [Framework] → API Call → Response
                                      │
                              ┌───────┴───────┐
                              │   Memory / Log │
                              └───────────────┘
```