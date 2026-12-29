#!/usr/bin/env bash
set -euo pipefail

echo "=== ClutchScale Pre-Deploy Security Gate ==="
if [ -f package-lock.json ]; then
  echo "1. npm audit (high/critical)..."
  npm audit --audit-level=high
fi
echo "2. Secret Pattern Scan..."
if git grep -nE '(sk_live_[A-Za-z0-9]{16,}|whsec_[A-Za-z0-9+/=]{16,}|re_[A-Za-z0-9_]{20,}|ghp_[A-Za-z0-9]{20,}|AIza[0-9A-Za-z_-]{30,})' -- ':!tests/' ':!*.md' ':!*.example'; then
  echo "ERROR: Potential hardcoded live secret detected!"
  exit 1
fi
echo "=== Pre-Deploy Security Gate PASSED ==="
