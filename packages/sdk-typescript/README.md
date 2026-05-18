# @agentpas/sdk

> TypeScript SDK — wrap any MCP server with AgentPas in a few lines of code.

This package provides the developer-facing SDK for integrating AgentPas into an existing MCP server. The goal is a 3–10 line integration.

## Status

Under active development. See the [Issues](../../../issues?q=label%3A%22area%3A+sdk%22) tab for tasks you can pick up.

## Intended Usage (Draft API)

```typescript
import { AgentPas } from "@agentpas/sdk";

const agentpas = new AgentPas({
  tools: {
    "get-weather": { price: 0.001 },      // 0.001 USDC per call
    "run-query":   { price: 0.05 },
  },
  wallet: {
    secretKey: process.env.STELLAR_SECRET_KEY,
    maxPerCall: 0.10,
    maxPerDay:  10.00,
  },
});

// Wrap your existing MCP server
agentpas.wrap(myMcpServer);
```

> API shape is not final. It will be defined as part of the first middleware issues.

## Setup

> Coming soon — setup instructions will be added as the package is built.
