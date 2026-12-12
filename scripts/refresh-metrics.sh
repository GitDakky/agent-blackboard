#!/usr/bin/env bash
# Fetch GitHub star counts for entries with a `github` slug; write metrics.json + dated snapshot.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
ENTRIES="${ROOT}/data/entries.yaml"
METRICS="${ROOT}/data/metrics.json"
SNAP_DIR="${ROOT}/data/metrics/snapshots"
TODAY="$(date -u +%Y-%m-%d)"

mkdir -p "$SNAP_DIR"

if ! command -v python3 >/dev/null; then
  echo "python3 required" >&2
  exit 1
fi

python3 - "$ENTRIES" "$METRICS" "$SNAP_DIR" "$TODAY" <<'PY'
import json, subprocess, sys, time
from pathlib import Path

entries_path, metrics_path, snap_dir, today = sys.argv[1:5]

try:
    import yaml
except ImportError:
    subprocess.check_call([sys.executable, "-m", "pip", "install", "-q", "pyyaml"])
    import yaml

data = yaml.safe_load(Path(entries_path).read_text())
repos = {}
for e in data.get("entries", []):
    gh = e.get("github")
    if gh:
        repos[e["id"]] = gh.strip()

def fetch_stars(slug: str) -> int | None:
    try:
        out = subprocess.check_output(
            ["gh", "api", f"repos/{slug}", "--jq", ".stargazers_count"],
            stderr=subprocess.DEVNULL,
            text=True,
        ).strip()
        return int(out)
    except (subprocess.CalledProcessError, ValueError):
        return None

stars: dict[str, int] = {}
missing: list[str] = []
for eid, slug in sorted(repos.items()):
    n = fetch_stars(slug)
    if n is None:
        missing.append(slug)
    else:
        stars[eid] = n
    time.sleep(0.15)

payload = {
    "refreshed_at": f"{today}T{time.strftime('%H:%M:%SZ', time.gmtime())}",
    "date": today,
    "stars": stars,
    "missing_repos": missing,
}

Path(metrics_path).write_text(json.dumps(payload, indent=2) + "\n")
snap = Path(snap_dir) / f"{today}.json"
snap.write_text(json.dumps(payload, indent=2) + "\n")

print(f"Wrote {metrics_path} ({len(stars)} repos, {len(missing)} missing)")
if missing:
    print("Missing:", ", ".join(missing[:20]), "..." if len(missing) > 20 else "", file=sys.stderr)
PY