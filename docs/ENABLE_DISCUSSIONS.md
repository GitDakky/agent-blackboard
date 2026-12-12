# Enable GitHub Discussions — owner supplement (~60s)

**Refreshed:** 2026-12-12T23:50Z (timer `github-1m-stars` — pin body **174** tools). Full paste kit: [`GITHUB_DISCUSSIONS.md`](GITHUB_DISCUSSIONS.md) · index: [`DISTRO_INDEX.md`](DISTRO_INDEX.md).

API still reports `has_discussions: false`. Only a repo **admin** can flip this (integration token PATCH **403**).

## Steps (GitHub UI)

1. Open **https://github.com/GitDakky/agent-blackboard/settings**
2. Scroll **Features** → check **Discussions**
3. Click **Set up discussions** → start with templates **Announcements**, **Q&A**, **Ideas**, **Show and tell** (disable unused categories later).
4. **Settings → Discussions → Categories** — ensure **Announcements** allows maintainers to pin.
5. Verify:

```bash
gh api repos/GitDakky/agent-blackboard --jq '{has_discussions:.has_discussions}'
```

Expect `true` within a minute.

## Immediately after enable

1. Fix **About + topics** first if still wrong — [`GITHUB_ABOUT.md`](GITHUB_ABOUT.md).
2. Pin the announcement from [`GITHUB_DISCUSSIONS.md`](GITHUB_DISCUSSIONS.md) (body already cites **174** tools @ 23:50Z refresh).
3. Paste status on [#12](https://github.com/GitDakky/agent-blackboard/issues/12) via [`ISSUE_12_STATUS.md`](ISSUE_12_STATUS.md).

## Do not

- Enable Discussions before About matches the README pitch (drives traffic to a confusing landing).
- Open ten categories or seed spam threads — one pinned announcement + one Q&A thread is enough at launch.