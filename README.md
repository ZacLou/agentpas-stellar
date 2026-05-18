# AgentPas

> Drop-in x402 micropayment middleware for MCP servers — powered by Stellar USDC

AgentPas is a lightweight, open-source middleware that adds seamless micropayments to any [MCP (Model Context Protocol)](https://modelcontextprotocol.io) server. It sits between AI agents and the tools they call, automatically handling payments in USDC on Stellar — so developers can monetize their tools without building complex billing infrastructure.

---

## Table of Contents

- [The Problem](#the-problem)
- [How It Works](#how-it-works)
- [Quick Integration (Preview)](#quick-integration-preview)
- [Architecture](#architecture)
- [Spending Policy System](#spending-policy-system)
- [Key Components](#key-components)
- [Planned Examples](#planned-examples)
- [Repository Structure](#repository-structure)
- [Roadmap](#roadmap)
- [Tech Stack](#tech-stack)
- [Contributing](#contributing)
- [License](#license)

---

## The Problem

AI agents (Claude, Cursor, Grok, and others) are rapidly adopting MCP to call external tools — search engines, data APIs, code interpreters, file processors, and more. Today, nearly all of these tools are free. Developers who build and maintain them have no simple, agent-native way to earn from usage — especially for high-frequency, low-value interactions where traditional billing (API keys, Stripe, subscriptions) is too heavy and not designed for autonomous agents.

AgentPas solves this by making payment a natural, automatic part of the MCP request flow. No billing backend. No API key management. Just USDC on Stellar, settled per call.

---

## How It Works

```
AI Agent  →  AgentPas Middleware  →  MCP Tool Server
                    │
                    ├── 1. Intercepts incoming tool request
                    ├── 2. Checks per-tool price + agent spending policy
                    ├── 3. Returns x402 Payment Required
                    ├── 4. Agent pays in USDC on Stellar (~5s finality)
                    ├── 5. Payment verified on-chain (or via Soroban)
                    └── 6. Request forwarded — developer earns USDC
```

**Step by step:**

1. An AI agent requests a tool via MCP (e.g., `get-weather`, `run-query`, `analyze-file`)
2. AgentPas middleware intercepts the request before it reaches the tool
3. Checks the configured price for that specific tool
4. Checks the agent's spending policy (per-call cap, session budget, daily limit)
5. Returns an x402 `Payment Required` response with payment details
6. The agent's pre-authorized wallet signs and broadcasts a USDC payment on Stellar
7. AgentPas verifies the payment on-chain in real time
8. The original request is forwarded to the actual MCP tool server
9. The tool responds normally — the developer earns USDC automatically

---

## Quick Integration (Preview)

> The final API will be defined through the first middleware issues. This shows the intended developer experience.

**Wrapping an existing MCP server:**

```typescript
import { AgentPas } from "@agentpas/sdk";

const agentpas = new AgentPas({
  tools: {
    "get-weather":  { price: 0.001 },   // 0.001 USDC per call
    "run-query":    { price: 0.05  },   // 0.05 USDC per call
    "analyze-file": { price: 0.02  },
  },
  wallet: {
    secretKey: process.env.STELLAR_SECRET_KEY,
  },
});

agentpas.wrap(myMcpServer);
```

**Agent-side spending policy (pre-authorized budget):**

```typescript
import { AgentWallet } from "@agentpas/sdk";

const wallet = new AgentWallet({
  secretKey: process.env.AGENT_STELLAR_KEY,
  policy: {
    maxPerCall:    0.10,   // never pay more than 0.10 USDC for a single tool call
    maxPerSession: 2.00,   // cap total spending per agent session
    maxPerDay:     10.00,  // hard daily limit
  },
});
```

That's it. The agent handles the rest automatically within the defined policy.

---

## Architecture

AgentPas is built as a transparent proxy. It does not modify the MCP protocol — it wraps it. Existing MCP tool servers require no changes beyond adding the AgentPas wrapper.

```
┌─────────────────────────────────────────────────────────┐
│                      AI Agent                           │
│         (Claude, Cursor, Grok, custom agent)            │
└───────────────────────┬─────────────────────────────────┘
                        │ MCP tool request
                        ▼
┌─────────────────────────────────────────────────────────┐
│                 AgentPas Middleware                      │
│                                                         │
│  ┌─────────────────┐    ┌──────────────────────────┐   │
│  │  x402 Handler   │    │   Spending Policy Engine  │   │
│  │                 │    │                           │   │
│  │ - Parse request │    │ - Per-call cap check      │   │
│  │ - Issue 402     │    │ - Session/daily limits    │   │
│  │ - Verify payment│    │ - Tool whitelist          │   │
│  └────────┬────────┘    └──────────────────────────┘   │
│           │                                             │
│  ┌────────▼────────────────────────────────────────┐   │
│  │            Stellar Payment Verifier              │   │
│  │   (on-chain check or Soroban contract query)    │   │
│  └────────────────────────────────────────────────┘   │
└───────────────────────┬─────────────────────────────────┘
                        │ verified request
                        ▼
┌─────────────────────────────────────────────────────────┐
│                 MCP Tool Server                         │
│         (unchanged — any existing MCP server)           │
└─────────────────────────────────────────────────────────┘
```

---

## Spending Policy System

The agent wallet problem — "who holds the key and who authorizes each payment?" — is solved with a layered policy system.

### v1 — Budget Envelopes (available at launch)

The developer pre-funds a dedicated Stellar account and configures a spending policy in the AgentPas SDK. The SDK holds the signing key server-side and enforces policy limits locally before signing any payment. The AI agent never has unconstrained access to funds.

```
Agent triggers tool call
    → AgentPas checks: is this within per-call cap? ✓
    → AgentPas checks: is this within daily budget? ✓
    → AgentPas signs + broadcasts USDC payment on Stellar
    → Payment confirmed (~5 seconds)
    → Tool request proceeds
```

### v2 — Soroban Spending Policy Contract (planned)

A Soroban smart contract acts as the trustless spending controller. The developer loads USDC into the contract. The agent holds a restricted key that can only invoke the contract — not move funds freely. The contract enforces all limits on-chain and emits auditable events.

Benefits over v1:
- Trustless — limits enforced by code on-chain, not by AgentPas server
- Auditable — all spending decisions are on-chain
- Composable — contracts can be upgraded with new policy types
- Transparent — tool developers can verify payment rules before accepting calls

---

## Key Components

| Component | Description | Status |
|---|---|---|
| **Core Middleware** | TypeScript proxy intercepting MCP tool calls and managing the x402 payment handshake | 🔨 In Progress |
| **x402 Protocol Support** | Machine-readable payment signaling — no human approval needed per transaction | 🔨 In Progress |
| **Stellar Payment Rail** | USDC on Stellar: ~5s finality, fractions-of-a-cent fees, real micropayments | 🔨 In Progress |
| **Budget Envelope System** | Server-side spending policy enforcement (v1) | 📋 Planned |
| **Soroban Policy Contract** | Trustless, on-chain spending enforcement via Soroban smart contract (v2) | 📋 Planned |
| **TypeScript SDK** | Drop-in library — wrap any MCP server in 3–10 lines of code | 📋 Planned |
| **Earnings Dashboard** | Web UI for monitoring per-tool revenue, usage, and payment history | 📋 Planned |
| **Python SDK** | Python SDK for the agent and tool developer sides | 📋 Planned |

---

## Planned Examples

These will live in the [`examples/`](examples/) directory as the core packages stabilize. Each example is a standalone, runnable integration.

| Example | Description | Difficulty |
|---|---|---|
| `weather-tool` | Wrap a simple weather MCP server with per-call USDC pricing | Beginner |
| `code-linter` | Per-call pricing for a compute-heavy linting tool | Intermediate |
| `data-api` | Budget envelope with daily spending limits and multiple tools | Intermediate |
| `soroban-policy` | Full v2 integration using a Soroban on-chain spending policy contract | Advanced |

Want to build one? Check the [`area: examples`](../../issues?q=label%3A%22area%3A+examples%22) issues.

---

## Repository Structure

```
agentpas/
├── packages/
│   ├── middleware/        # Core proxy middleware (TypeScript)
│   ├── sdk-typescript/    # TypeScript SDK for tool developers and agents
│   └── contracts/         # Soroban spending policy contracts (Rust)
├── examples/              # Standalone integration examples
└── .github/               # Issue templates, PR template, label setup
```

---

## Roadmap

### v1 — Foundation
- [ ] Core middleware proxy (TypeScript)
- [ ] x402 payment request / verification flow
- [ ] Stellar USDC payment broadcasting and confirmation
- [ ] Server-side budget envelope spending policy
- [ ] TypeScript SDK (`@agentpas/sdk`)
- [ ] Basic earnings dashboard
- [ ] `weather-tool` and `data-api` examples
- [ ] Full documentation

### v2 — Trustless
- [ ] Soroban spending policy contract (Rust)
- [ ] On-chain policy enforcement replacing server-side budget envelopes
- [ ] Contract event indexing for dashboard
- [ ] `soroban-policy` example
- [ ] Python SDK

### v3 — Ecosystem
- [ ] Rust SDK
- [ ] MCP client-native payment wallet proposal (spec contribution)
- [ ] Multi-agent / nested agent payment support
- [ ] Tool registry — discover and browse priced MCP tools

---

## Tech Stack

| Layer | Technology |
|---|---|
| Middleware & SDK | TypeScript / Node.js |
| Payment Protocol | x402 (HTTP 402 Payment Required) |
| Blockchain | Stellar |
| Stablecoin | USDC (Circle) on Stellar |
| Smart Contracts | Rust / Soroban SDK |
| Dashboard | TBD (community proposal welcome) |

---

## Contributing

AgentPas is a community-driven project participating in **Stellar Wave 5**. We welcome contributors of all experience levels — from writing examples and documentation to building core middleware and Soroban contracts.

**How to get started:**

1. Read [CONTRIBUTING.md](CONTRIBUTING.md)
2. Browse [open issues](../../issues)
3. Filter by `difficulty: beginner` if you're new to the project
4. Comment on an issue to claim it — a maintainer will assign it to you

Issues are labeled by difficulty (`beginner`, `intermediate`, `advanced`) and area (`middleware`, `sdk`, `contracts`, `dashboard`, `examples`).

---

## License

[MIT](LICENSE)
