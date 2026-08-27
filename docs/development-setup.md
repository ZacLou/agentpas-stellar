# Development Setup Guide

Get a working development environment for agentpas-stellar in under 10 minutes.

## Prerequisites

| Tool | Version | Install |
|------|---------|---------|
| **Node.js** | ≥ 20 | [nodejs.org](https://nodejs.org) or `brew install node` (macOS) |
| **pnpm** | ≥ 9 | `npm install -g pnpm` or [pnpm.io](https://pnpm.io/installation) |
| **Rust** | latest stable | [rustup.rs](https://rustup.rs) |
| **Stellar CLI** | latest | `cargo install stellar-cli --features opt` |

## Quick Start

### 1. Clone the repo

```bash
git clone https://github.com/agentpas/agentpas-stellar.git
cd agentpas-stellar
```

### 2. Install dependencies

```bash
pnpm install
```

This installs all workspace packages and links them together.

### 3. Build all packages

```bash
pnpm build
```

### 4. Run linting

```bash
pnpm lint
```

### 5. Format code

```bash
pnpm format
```

### 6. Type check

```bash
pnpm typecheck
```

## Package Structure

```
agentpas-stellar/
├── packages/
│   ├── contracts/         # Soroban smart contracts (Rust)
│   ├── middleware/         # x402 payment middleware (TypeScript)
│   └── sdk-typescript/    # TypeScript SDK
├── docs/                  # Documentation
├── package.json           # Root workspace config
├── pnpm-workspace.yaml    # pnpm workspace definition
└── tsconfig.base.json     # Shared TypeScript config
```

## Common Issues

### `pnpm: command not found`
Make sure pnpm is installed globally: `npm install -g pnpm`

### TypeScript errors after install
Run `pnpm install` from the root to ensure all workspace packages are linked.

### Rust build fails
Make sure you have the `wasm32-unknown-unknown` target:
```bash
rustup target add wasm32-unknown-unknown
```

## Need Help?

Open a [GitHub issue](https://github.com/agentpas/agentpas-stellar/issues) or join the discussion.
