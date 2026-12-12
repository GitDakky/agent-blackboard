#!/usr/bin/env bash
set -euo pipefail
REPO="${1:-GitDakky/awesome-ai-coding}"
GOAL=1000000
STARS=$(curl -fsSL "https://api.github.com/repos/${REPO}" | python3 -c "import sys,json; print(json.load(sys.stdin).get('stargazers_count', 0))" 2>/dev/null || echo "0")
GAP=$((GOAL - STARS))
echo "Repository: ${REPO}"
echo "Stars: ${STARS} | Gap: ${GAP}"