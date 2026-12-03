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
if ! grep -q 'update_card' "$root/plugins/teamcare-sprint/commands/update.md" 2>/dev/null; then
  echo "FAIL: commands/update.md must exist and use update_card" >&2
  exit 1
fi
if ! grep -q 'send_eod' "$root/plugins/teamcare-sprint/commands/eod.md" 2>/dev/null || ! grep -q 'preview' "$root/plugins/teamcare-sprint/commands/eod.md"; then
  echo "FAIL: commands/eod.md must exist and preview send_eod before posting" >&2
  exit 1
fi
if ! grep -q 'screenshot_confirm' "$root/plugins/teamcare-sprint/commands/eod.md" || ! grep -q 'never production' "$root/plugins/teamcare-sprint/commands/eod.md"; then
  echo "FAIL: commands/eod.md must confirm screenshot uploads and keep the no-production rule" >&2
  exit 1
fi
if ! grep -q 'set_days_off' "$root/plugins/teamcare-sprint/commands/days-off.md" 2>/dev/null; then
  echo "FAIL: commands/days-off.md must exist and use set_days_off" >&2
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
