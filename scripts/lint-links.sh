#!/usr/bin/env bash
# HTTP check for external URLs in README.md (best-effort).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
README="${ROOT}/README.md"

extract_urls() {
  grep -oE '\]\(https?://[^)]+\)' "$README" | sed 's/^](//;s/)$//'
  grep -oE '(^|[^"(])https?://[^)>\s"]+' "$README" | grep -v '^\]' || true
}

check_url() {
  local u="$1"
  local code
  code=$(curl -o /dev/null -s -w "%{http_code}" -L --max-time 20 \
    -A "awesome-ai-coding-link-check/1.0" "$u" 2>/dev/null || echo "000")

  # npm package pages often 403 bots; registry metadata is authoritative
  if [[ "$u" =~ ^https://www\.npmjs\.com/package/(.+)$ ]]; then
    local pkg="${BASH_REMATCH[1]}"
    local reg_code
    reg_code=$(curl -o /dev/null -s -w "%{http_code}" --max-time 15 \
      "https://registry.npmjs.org/${pkg}" 2>/dev/null || echo "000")
    if [[ "$reg_code" =~ ^[23] ]]; then
      echo "OK ${reg_code} (registry) $u"
      return 0
    fi
  fi

  if [[ "$code" =~ ^[23] ]] || [[ "$code" == "429" ]]; then
    echo "OK $code $u"
    return 0
  fi
  echo "FAIL $code $u" >&2
  return 1
}

urls=$( { extract_urls; } | sed 's/[.,;:])]*$//' | sort -u)
fail=0

while IFS= read -r u; do
  [[ -z "$u" ]] && continue
  [[ "$u" == \#* ]] && continue
  check_url "$u" || fail=1
done <<< "$urls"

exit $fail