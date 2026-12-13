#!/usr/bin/env bash
# HTTP check for external URLs in README.md (best-effort).
#
# 403 responses are treated as WARN (pass): many assistant/SaaS homepages block
# unauthenticated bots while the links remain valid for humans.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
README="${ROOT}/README.md"

extract_urls() {
  python3 - "$README" <<'PY'
import re
import sys
from pathlib import Path

path = Path(sys.argv[1])
text = path.read_text(encoding="utf-8")
urls = set(re.findall(r"\]\((https?://[^)]+)\)", text))
urls.update(re.findall(r"(?<!\()\bhttps?://[^\s|)<>\[\]\"]+", text))
for u in sorted(urls):
    u = u.rstrip(".,;:")
    if u and not u.startswith("#"):
        print(u)
PY
}

github_api_status() {
  local u="$1"
  if [[ ! "$u" =~ ^https://github.com/([^/]+)/([^/#?]+) ]]; then
    return 1
  fi
  local owner="${BASH_REMATCH[1]}"
  local repo="${BASH_REMATCH[2]}"
  repo="${repo%.git}"
  curl -o /dev/null -s -w "%{http_code}" --max-time 15 \
    -H "Accept: application/vnd.github+json" \
    -H "User-Agent: awesome-ai-coding-link-check" \
    "https://api.github.com/repos/${owner}/${repo}" 2>/dev/null || echo "000"
}

fetch_code() {
  local u="$1"
  curl -o /dev/null -s -w "%{http_code}" -L --max-time 20 \
    -A "Mozilla/5.0 (compatible; awesome-ai-coding-link-check/1.0; +https://github.com/GitDakky/agent-blackboard)" \
    "$u" 2>/dev/null || echo "000"
}

check_url() {
  local u="$1"
  local code
  code=$(fetch_code "$u")
  # Transient upstream 5xx (seen: glama.ai/mcp/servers) — one retry before fail
  if [[ "$code" =~ ^5 ]]; then
    sleep 2
    local retry
    retry=$(fetch_code "$u")
    if [[ "$retry" =~ ^[23] ]] || [[ "$retry" == "429" ]]; then
      echo "OK ${retry} (retry after ${code}) $u"
      return 0
    fi
    if [[ "$retry" =~ ^5 ]]; then
      echo "WARN ${retry} (transient 5xx) $u"
      return 0
    fi
    code="$retry"
  fi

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

  if [[ "$code" == "403" ]] || [[ "$code" == "402" ]]; then
    echo "WARN $code (bot wall / paywall) $u"
    return 0
  fi

  if [[ "$u" =~ ^https://github.com/ ]]; then
    local api_code
    api_code=$(github_api_status "$u")
    if [[ "$api_code" == "200" ]]; then
      echo "OK 200 (GitHub API) $u"
      return 0
    fi
    if [[ "$api_code" == "403" ]] || [[ "$api_code" == "429" ]]; then
      echo "WARN ${api_code} (GitHub API rate/limit) $u"
      return 0
    fi
    if [[ "$api_code" == "404" ]]; then
      echo "FAIL 404 (GitHub API) $u" >&2
      return 1
    fi
  fi

  echo "FAIL $code $u" >&2
  return 1
}

mapfile -t urls < <(extract_urls)
fail=0

for u in "${urls[@]}"; do
  [[ -z "$u" ]] && continue
  check_url "$u" || fail=1
done

exit $fail