#!/usr/bin/env python3
"""Generate README.md and LEADERBOARD.md from data/entries.yaml + data/metrics.json."""
from __future__ import annotations

import json
import sys
from datetime import datetime, timedelta
from pathlib import Path

try:
    import yaml
except ImportError:
    import subprocess

    subprocess.check_call([sys.executable, "-m", "pip", "install", "-q", "pyyaml"])
    import yaml

ROOT = Path(__file__).resolve().parents[1]
ENTRIES = ROOT / "data" / "entries.yaml"
METRICS = ROOT / "data" / "metrics.json"
SNAP_DIR = ROOT / "data" / "metrics" / "snapshots"
README = ROOT / "README.md"
LEADERBOARD = ROOT / "LEADERBOARD.md"


def load_previous_stars(current_date: str) -> dict[str, int]:
    """Load the newest snapshot strictly before current_date."""
    if not SNAP_DIR.is_dir():
        return {}
    dates = sorted(p.stem for p in SNAP_DIR.glob("*.json") if p.stem < current_date)
    if not dates:
        return {}
    prev = json.loads((SNAP_DIR / f"{dates[-1]}.json").read_text())
    return prev.get("stars", {})


def trend_arrow(cur: int | None, prev: int | None) -> str:
    if cur is None:
        return "—"
    if prev is None:
        return "new"
    if cur > prev:
        return "↑"
    if cur < prev:
        return "↓"
    return "→"


def fmt_stars(n: int | None) -> str:
    if n is None:
        return "—"
    return f"{n:,}"


def table_row(name: str, stars: str, added: str, trend: str, link: str, desc: str) -> str:
    return f"| [{name}]({link}) | {stars} | {added} | {trend} | {link} | {desc} |"


def main() -> None:
    data = yaml.safe_load(ENTRIES.read_text())
    metrics = json.loads(METRICS.read_text()) if METRICS.exists() else {"stars": {}, "date": "—"}
    star_map: dict[str, int] = metrics.get("stars", {})
    refresh_date = metrics.get("date", datetime.utcnow().strftime("%Y-%m-%d"))
    prev_stars = load_previous_stars(refresh_date)

    cats = {c["id"]: c for c in data["categories"]}
    by_cat: dict[str, list] = {cid: [] for cid in cats}
    for e in data["entries"]:
        by_cat.setdefault(e["category"], []).append(e)

    total = len(data["entries"])
    oss_with_gh = sum(1 for e in data["entries"] if e.get("github"))

    readme_parts: list[str] = []
    readme_parts.append(
        """<p align="center">
  <img src="https://img.shields.io/badge/Stars-goal%3A%201M-yellow?style=for-the-badge&logo=github" alt="Star goal" />
  <img src="https://img.shields.io/github/stars/GitDakky/agent-blackboard?style=for-the-badge&logo=github&label=Stars" alt="Current stars" />
</p>

<h1 align="center">Awesome AI Coding</h1>

<p align="center">
  <strong>The curated, <em>daily-refreshed</em> list of tools that make AI actually ship code — assistants, agents, frameworks, MCP, memory, and rules.</strong>
</p>

<p align="center">
  <a href="LEADERBOARD.md">Leaderboard</a> ·
  <a href="DAILY_REFRESH.md">Daily refresh</a> ·
  <a href="#personal-assistant-agents">Assistants</a> ·
  <a href="#commercial-coding-agents">Commercial</a> ·
  <a href="#oss-coding-agents">OSS agents</a> ·
  <a href="#agent-frameworks">Frameworks</a> ·
  <a href="#mcp-servers">MCP</a> ·
  <a href="#contribute">Contribute</a>
</p>

---

**Temporal list:** every entry has an **Added** date; GitHub **Stars** and **Trend** (↑→↓) refresh daily from [`data/metrics.json`](data/metrics.json) (see [DAILY_REFRESH.md](DAILY_REFRESH.md)). **Source of truth:** [`data/entries.yaml`](data/entries.yaml).

**Last metrics refresh:** """
        + metrics.get("refreshed_at", "not yet run")
        + f" · **{total}** entries · **{oss_with_gh}** tracked GitHub repos.\n\n"
        + """If this saves you an afternoon of tab-hunting, **leave a star** — it's how other builders find the list.
"""
    )

    for cat in data["categories"]:
        cid = cat["id"]
        items = by_cat.get(cid, [])
        if not items:
            continue
        readme_parts.append(f"\n## {cat['title']}\n")
        if cat.get("description"):
            readme_parts.append(f"{cat['description']}\n")
        if cid == "mcp_servers":
            readme_parts.append(
                "> Mega-lists: [punkpeye/awesome-mcp-servers](https://github.com/punkpeye/awesome-mcp-servers) · "
                "[Glama MCP directory](https://glama.ai/mcp/servers) · [Smithery](https://smithery.ai)\n"
            )
        readme_parts.append("| Name | Stars | Added | Trend | Link | Notes |\n|------|------:|-------|:-----:|------|-------|\n")
        for e in sorted(items, key=lambda x: (-star_map.get(x["id"], 0) if x.get("github") else 0, x["name"])):
            eid = e["id"]
            cur = star_map.get(eid)
            prev = prev_stars.get(eid)
            tr = trend_arrow(cur, prev)
            stars_col = fmt_stars(cur) if e.get("github") else "—"
            readme_parts.append(
                table_row(e["name"], stars_col, e["added"], tr, e["link"], e.get("description", "")) + "\n"
            )

    readme_parts.append(
        """
## Contribute

1. Edit **`data/entries.yaml`** (one entry per tool; include `added: YYYY-MM-DD` for new rows).
2. Run `scripts/refresh-metrics.sh` and `scripts/generate-readme.py` (or let the daily GitHub Action do it).
3. PR must pass the link check (`.github/workflows/links.yml`).

See [CONTRIBUTING.md](CONTRIBUTING.md) · launch notes [docs/SHARE.md](docs/SHARE.md) · rename checklist [RENAME_AND_SHIP.md](RENAME_AND_SHIP.md).

## License

[![CC0](https://img.shields.io/badge/license-CC0-lightgrey.svg)](LICENSE) — public domain list. Trademarks belong to their owners.

<p align="center"><sub>⭐️ Star = bookmark for the next time you set up a new machine.</sub></p>
"""
    )

    README.write_text("".join(readme_parts))

    # LEADERBOARD.md — OSS GitHub repos only
    rows = []
    for e in data["entries"]:
        if not e.get("github"):
            continue
        eid = e["id"]
        cur = star_map.get(eid)
        if cur is None:
            continue
        prev = prev_stars.get(eid)
        delta = (cur - prev) if prev is not None else None
        rows.append(
            {
                "name": e["name"],
                "stars": cur,
                "delta": delta,
                "trend": trend_arrow(cur, prev),
                "added": e["added"],
                "link": e["link"],
                "category": cats[e["category"]]["title"],
            }
        )
    rows.sort(key=lambda r: -r["stars"])

    lb: list[str] = [
        "# Leaderboard — open-source AI coding\n",
        "\nRanked by **GitHub stars** from the latest [`data/metrics.json`](data/metrics.json) snapshot. "
        f"**Trend** compares against the previous daily snapshot in [`data/metrics/snapshots/`](data/metrics/snapshots/).\n\n",
        f"**As of:** {metrics.get('refreshed_at', '—')} · **{len(rows)}** ranked repos\n\n",
        "## External leaderboards\n\n",
        "- [GitHub Trending](https://github.com/trending)\n",
        "- [OSS Insight — AI repositories](https://ossinsight.io/collections/artificial-intelligence/)\n",
        "- [Hugging Face — trending spaces & models](https://huggingface.co/spaces)\n",
        "- [State of AI Coding Tools (community trackers)](https://github.com/search?q=awesome+ai+coding&type=repositories)\n\n",
        "## Top OSS projects in this list\n\n",
        "| Rank | Name | Stars | Δ (day) | Trend | Added | Category | Link |\n",
        "|-----:|------|------:|--------:|:-----:|-------|----------|------|\n",
    ]
    for i, r in enumerate(rows[:50], 1):
        delta_s = f"{r['delta']:+,}" if r["delta"] is not None else "—"
        lb.append(
            f"| {i} | {r['name']} | {r['stars']:,} | {delta_s} | {r['trend']} | {r['added']} | {r['category']} | {r['link']} |\n"
        )
    if len(rows) > 50:
        lb.append(f"\n_…and {len(rows) - 50} more tracked in category tables in [README.md](README.md)._ \n")
    LEADERBOARD.write_text("".join(lb))
    print(f"Wrote {README} and {LEADERBOARD} ({total} entries, {len(rows)} ranked)")


if __name__ == "__main__":
    main()