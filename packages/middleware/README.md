# @agentpas/middleware

> Core proxy middleware — intercepts MCP tool calls and handles the x402 payment flow.

This package is the heart of AgentPas. It sits between AI agents and MCP tool servers, managing payment negotiation, verification, and request forwarding.

## Status

Under active development. See the [Issues](../../../issues?q=label%3A%22area%3A+middleware%22) tab for tasks you can pick up.

## Responsibilities

- Intercept incoming MCP tool requests
- Check configured per-tool pricing
- Issue x402 `Payment Required` responses
- Verify Stellar USDC payments (on-chain)
- Forward verified requests to the actual MCP tool server
- Enforce spending policies (budget envelopes in v1, Soroban contracts in v2)

## Setup

> Coming soon — setup instructions will be added as the package is built.
