#!/usr/bin/env bash
# Run this once after creating the GitHub repo to set up all labels.
# Requires: gh CLI authenticated (gh auth login)
# Usage: bash .github/scripts/setup-labels.sh

set -e

REPO="agentpas/agentpas"

echo "Setting up labels for $REPO..."

# ── Difficulty ────────────────────────────────────────────────────────────────
gh label create "difficulty: beginner"      --repo "$REPO" --color "0e8a16" --description "Good for first-time contributors" --force
gh label create "difficulty: intermediate"  --repo "$REPO" --color "e4e669" --description "Requires some codebase familiarity" --force
gh label create "difficulty: advanced"      --repo "$REPO" --color "b60205" --description "Complex — involves architecture or deep domain knowledge" --force

# ── Area ──────────────────────────────────────────────────────────────────────
gh label create "area: middleware"  --repo "$REPO" --color "0075ca" --description "Core TypeScript proxy middleware" --force
gh label create "area: sdk"         --repo "$REPO" --color "0075ca" --description "Language SDKs (TypeScript, Python, Rust)" --force
gh label create "area: contracts"   --repo "$REPO" --color "0075ca" --description "Soroban smart contracts" --force
gh label create "area: dashboard"   --repo "$REPO" --color "0075ca" --description "Earnings and usage dashboard" --force
gh label create "area: docs"        --repo "$REPO" --color "0075ca" --description "Documentation" --force
gh label create "area: examples"    --repo "$REPO" --color "0075ca" --description "Integration examples and demos" --force

# ── Type ──────────────────────────────────────────────────────────────────────
gh label create "type: feature"  --repo "$REPO" --color "a2eeef" --description "New feature or enhancement" --force
gh label create "type: bug"      --repo "$REPO" --color "d73a4a" --description "Something is broken" --force
gh label create "type: task"     --repo "$REPO" --color "e4e669" --description "Scoped unit of work" --force
gh label create "type: question" --repo "$REPO" --color "d876e3" --description "Question or discussion" --force

# ── Status ────────────────────────────────────────────────────────────────────
gh label create "status: available"     --repo "$REPO" --color "c2e0c6" --description "Ready to be claimed by a contributor" --force
gh label create "status: in-progress"   --repo "$REPO" --color "fef2c0" --description "Actively being worked on" --force
gh label create "status: needs-review"  --repo "$REPO" --color "fbca04" --description "PR submitted, awaiting review" --force
gh label create "status: blocked"       --repo "$REPO" --color "e4e669" --description "Blocked by another issue or dependency" --force

# ── Special ───────────────────────────────────────────────────────────────────
gh label create "good first issue"  --repo "$REPO" --color "7057ff" --description "Great starting point for new contributors" --force
gh label create "help wanted"       --repo "$REPO" --color "008672" --description "Extra attention needed" --force
gh label create "stellar-wave"      --repo "$REPO" --color "1d76db" --description "Tracked as part of Stellar Wave 5" --force

echo "All labels created successfully."
