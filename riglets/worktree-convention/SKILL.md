---
name: worktree-convention
description: Where checkouts and git worktrees live — one main per repo, all worktrees in one dedicated root, git-only lifecycle, orphan and private-fork rules
---

# Worktree convention

One main checkout per repo, all worktrees in one place. Same rules in every
repo, every account — nothing here names a repo, host, or account.

## Placement

- One main checkout per repo. Servers: `~/Repositories/<repo>/`; a host's own
  config repo may live at its canonical path (`~/.config/<name>`).
- Linked worktrees live in a `.worktrees/<slug>/` subdirectory of the main
  checkout — the canonical, repo-scoped shape. Machines that predate this may
  keep a sibling `~/Worktrees/<repo>-<slug>/` root instead. `<slug>` is the
  branch name lowercased with `/` → `-`. One convention per machine; never
  scatter worktrees across `$HOME` or `~/.cache`.
- `.worktrees/` must be gitignored so it never lands in history.
- Tool-managed trees (`.bb/`, `.claude/worktrees/`, `.gemini/...`, `~/.cache/`
  scratchpads) belong to their tools: never move, prune, or delete them.
- No worktrees under `/tmp` for anything meant to survive a reboot.

## Lifecycle — git only, never bare `mv`

- Create: `git -C <main> worktree add ~/Worktrees/<repo>-<slug> <branch>`
- Move: `git -C <main> worktree move <old-path> <new-path>` — a plain `mv`
  corrupts the worktree's `.git` gitdir pointer and the parent's
  `.git/worktrees/` admin entry.
- Inspect: `git -C <main> worktree list --porcelain`. Before removing,
  `git -C <wt> status --porcelain` — a dirty tree is never force-removed;
  the dirt moves with `worktree move`.
- Remove: `git -C <main> worktree remove <path>`. Run `worktree prune -v`
  only after paths are already gone — never to "clean up" live entries.

## Orphans

A worktree whose `.git` gitdir target no longer exists (parent checkout
deleted or moved without `worktree move`) is git-inoperable: no
fetch/pull/status. Do not delete it blindly and do not `prune` it away —
quarantine with a plain `mv` (the git metadata is already dead) and let a
human decide. Confirm death first: the `.git` file names the expected admin
path; if that path is gone, it is an orphan.

## Private forks — `origin` / `upstream`

A private fork of a public repo keeps two remotes with the same names
everywhere: `origin` is the private copy, `upstream` is the public source.
Sync locally: `git fetch upstream`, merge into the working branch, push to
`origin`. Never push fork-local work to `upstream`.
