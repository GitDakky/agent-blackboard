# GitHub Sponsors — Awesome AI Coding (owner checklist)

**Refreshed:** 2026-12-13T03:50Z (timer `github-1m-stars`) · **198** tools · **158** tracked repos · metrics `2026-12-13T03:42:13Z`. Index: [`DISTRO_INDEX.md`](DISTRO_INDEX.md) · checklist: [`LAUNCH_CHECKLIST.md`](LAUNCH_CHECKLIST.md).

## Pre-flight

1. **GitHub About + topics** — [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md) (sponsors link from README; API still shows *Postgres blackboard* until owner paste).
2. **CC0 list stays CC0** — sponsorship funds ops (metrics cron, issue triage time), not paid placement in `entries.yaml`.
3. **After** About fix; **≥24h** after duplicate Show HN / newsletter with the same hook.
4. Repo URL (until rename): `https://github.com/GitDakky/agent-blackboard`

## Enable Sponsors (profile UI, ~10 min)

| Step | Where | Notes |
|------|--------|--------|
| Apply for GitHub Sponsors | [github.com/sponsors](https://github.com/sponsors) | Individual or org; complete tax/profile |
| Create sponsorship tiers | Sponsors dashboard | 3 tiers is enough to start |
| Link sponsored repo | Sponsors → **Featured repositories** | Add `agent-blackboard` (or post-rename `awesome-ai-coding`) |
| Add `FUNDING.yml` | Repo root | See snippet below — enables “Sponsor” button on repo |

### Suggested tiers (edit to taste)

| Tier | Name | Pitch |
|------|------|--------|
| $5/mo | **Coffee** | Thanks + name in [`CONTRIBUTING.md`](../CONTRIBUTING.md) sponsors line (optional) |
| $25/mo | **Maintainer time** | Priority review for well-formed tool PRs (no queue jump for paid entries) |
| $100/mo | **Ops sponsor** | Named in monthly [#12](https://github.com/GitDakky/agent-blackboard/issues/12) progress paste if you want visibility |

**Do not** promise: guaranteed awesome-list PR inclusion, star campaigns, or removal of competitors from the list.

## `FUNDING.yml` (commit to `main`)

```yaml
# Docs: https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/displaying-a-sponsor-button-in-your-repository
github: GitDakky
```

Optional third-party keys (only if you actually use them): `patreon`, `ko_fi`, `open_collective`, `issuehunt`.

After merge, verify: repo **About** sidebar shows **Sponsor** next to star/fork.

## README one-liner (after `FUNDING.yml` ships)

Add under **Contributing** (keep it short):

> **Sponsors:** fund metrics automation and review time — [GitHub Sponsors](https://github.com/sponsors/GitDakky) · list entries remain CC0 and PR-driven.

## Cross-post (one paragraph)

Use in newsletter / LinkedIn **after** About fix, not same hour as Show HN:

> **Awesome AI Coding** is a CC0 install list (**198** tools, **158** tracked repos) with daily GitHub star leaderboard — MCPs, Cursor, agents, rules. If the list saves you setup time, [GitHub Sponsors](https://github.com/sponsors/GitDakky) helps keep the cron and triage sustainable. No paid placements in the YAML.

## Do not

- Tie sponsorship to starring the repo or opening awesome-list PRs on other repos.
- Add sponsor-only tools to `entries.yaml` without the same PR bar as everyone else.
- Enable Sponsors before About/description matches the README pitch (confusing funnel).

## After enable

- Paste Sponsors profile URL on [issue #12](https://github.com/GitDakky/agent-blackboard/issues/12).
- `./scripts/star-gap.sh GitDakky/agent-blackboard` on the next timer tick when stars move.