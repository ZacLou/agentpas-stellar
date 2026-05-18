# agentpas-contracts

> Soroban smart contracts — trustless, on-chain spending policy enforcement.

This package contains the Rust/Soroban smart contracts that power AgentPas v2's trustless payment verification and spending policy system.

## Status

Planned for v2. See the [Issues](../../../issues?q=label%3A%22area%3A+contracts%22) tab for tasks you can pick up.

## Responsibilities

- Accept USDC deposits from developers/agents
- Enforce spending policies on-chain:
  - Per-call payment cap
  - Daily / session budget limits
  - Tool endpoint whitelist
  - Cooldown periods
- Execute verified USDC transfers to tool developers
- Emit on-chain events for dashboard indexing

## Tech Stack

- **Language**: Rust
- **SDK**: [Soroban SDK](https://soroban.stellar.org)
- **Network**: Stellar (testnet first, mainnet on stable release)

## Setup

> Coming soon — setup instructions will be added as the contracts are scaffolded.
