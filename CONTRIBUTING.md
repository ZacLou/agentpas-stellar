# Contributing to AgentPas

Thank you for your interest in contributing to AgentPas! This project is community-driven and participates in **Stellar Wave 5**. We welcome contributors of all experience levels.

---

## Table of Contents

- [How to Find Work](#how-to-find-work)
- [Claiming an Issue](#claiming-an-issue)
- [Setting Up Your Environment](#setting-up-your-environment)
- [Submitting a Pull Request](#submitting-a-pull-request)
- [Branch Naming](#branch-naming)
- [Code Style](#code-style)
- [Need Help?](#need-help)

---

## How to Find Work

All tasks are tracked in the [Issues](../../issues) tab. Issues are labeled to help you find the right task:

**By difficulty:**
- `difficulty: beginner` — Good for first-time contributors. Well-scoped with clear acceptance criteria.
- `difficulty: intermediate` — Requires some familiarity with the codebase or the tech stack.
- `difficulty: advanced` — Complex tasks involving architecture decisions or deep domain knowledge.

**By area:**
- `area: middleware` — Core TypeScript proxy
- `area: sdk` — TypeScript (or other language) SDKs
- `area: contracts` — Soroban smart contracts (Rust)
- `area: dashboard` — Earnings and usage dashboard
- `area: docs` — Documentation improvements
- `area: examples` — Integration examples and demos

Start with `difficulty: beginner` if you're new to the project. Filter by area to find tasks that match your skills.

---

## Claiming an Issue

1. Find an issue labeled `status: available`
2. **Comment on the issue** expressing your interest — do not open a PR without being assigned first
3. A maintainer will assign the issue to you, typically within 48 hours
4. Once assigned, you have **7 days** to submit a PR — comment on the issue if you need an extension

> One issue per contributor at a time. This keeps things moving and prevents stale assignments.

---

## Setting Up Your Environment

See the **[Development Setup Guide](docs/development-setup.md)** for step-by-step instructions to get a working environment in under 10 minutes.

**Prerequisites:**
- Node.js 20+
- pnpm
- Rust (for Soroban contracts)
- Stellar CLI

---

## Submitting a Pull Request

1. Fork the repository
2. Create a branch from `main` (see [Branch Naming](#branch-naming))
3. Make your changes
4. Ensure your code follows the [Code Style](#code-style) guidelines
5. Open a PR against `main`

**Your PR description must include:**
- A reference to the issue it resolves: `Closes #<issue-number>`
- A brief summary of what you changed and why
- Any testing steps the reviewer should follow

PRs that don't reference an issue or have no description will not be reviewed until updated.

---

## Branch Naming

```
feat/short-description       # New feature
fix/short-description        # Bug fix
docs/short-description       # Documentation only
chore/short-description      # Maintenance, config, tooling
contracts/short-description  # Soroban contract work
```

---

## Code Style

**TypeScript:**
- ESLint + Prettier (config will be provided in each package)
- Use explicit types — avoid `any`
- Keep functions small and single-purpose

**Rust (Soroban contracts):**
- Standard `rustfmt` formatting
- Follow Soroban SDK conventions

**General:**
- Write self-documenting code — names over comments
- Keep PRs focused: one issue, one PR
- Don't include unrelated changes in your PR

---

## Need Help?

- Comment on the relevant issue — maintainers check regularly
- Open a [Discussion](../../discussions) for broader questions
- Be specific: share what you tried, what happened, and what you expected

We're here to help. No question is too small.
