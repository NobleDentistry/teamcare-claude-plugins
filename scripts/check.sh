#!/usr/bin/env bash
# Validates the marketplace and plugin, and blocks pre-allowed board tools or secrets.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"

claude plugin validate "$root"
claude plugin validate "$root/plugins/teamcare-sprint"

if ! grep -q 'add_card' "$root/plugins/teamcare-sprint/commands/board-add.md" 2>/dev/null; then
  echo "FAIL: commands/board-add.md must exist and use add_card" >&2
  exit 1
fi

# Plugin tools are named mcp__plugin_teamcare-sprint_teamcare-sprint__*; none may be pre-allowed.
if grep -rEn --exclude-dir=.git --exclude=check.sh 'teamcare-sprint__' "$root"; then
  echo "FAIL: board tools must not be pre-allowed" >&2
  exit 1
fi

if grep -rEin --exclude-dir=.git --exclude=check.sh '(token|secret|password)[[:space:]]*["]?[[:space:]]*[:=]' "$root"; then
  echo "FAIL: looks like a credential in the repo" >&2
  exit 1
fi

echo "OK"
