#!/usr/bin/env bash
# Prints progress toward 1,000,000 GitHub stars (after publish).
set -euo pipefail

REPO="${1:-}"
GOAL=1000000

if [[ -z "$REPO" ]]; then
  echo "Usage: $0 OWNER/REPO" >&2
  echo "Example: $0 acme/agent-blackboard" >&2
  exit 1
fi

STARS=$(curl -fsSL "https://api.github.com/repos/${REPO}" | python3 -c "import sys,json; print(json.load(sys.stdin).get('stargazers_count', 0))" 2>/dev/null || echo "0")
GAP=$((GOAL - STARS))

echo "Repository: ${REPO}"
echo "Stars:      ${STARS}"
echo "Goal:       ${GOAL}"
echo "Gap:        ${GAP}"
if [[ "$STARS" -gt 0 ]]; then
  PCT=$(python3 -c "print(f'{${STARS}/${GOAL}*100:.6f}')")
  echo "Progress:   ${PCT}%"
fi