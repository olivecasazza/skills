# First arg: the defining flake's `self` (unused here).
_:
# Second arg: module args from evalModules.
{ riglib, ... }:
{
  config.riglets.worktree-convention = {
    meta = {
      description = "Where checkouts and git worktrees live — one main per repo, all worktrees in one dedicated root, git-only lifecycle, orphan and private-fork rules";
      intent = "playbook";
      whenToUse = [
        "When creating, moving, or removing a git worktree"
        "When deciding where a new checkout or worktree should live"
        "When a worktree's .git pointer dangles (parent checkout gone)"
        "When setting up or syncing a private fork of a public repo"
      ];
      keywords = [
        "worktree"
        "checkout"
        "git"
        "fork"
        "upstream"
        "convention"
      ];
      status = "draft";
      version = "0.1.0";
    };

    # Pure strategy doc — no tool script. SKILL.md lives on disk (not inline)
    # so rigup symlinks the directory as one skill (discovery is
    # non-recursive per skill), the same shape as gpu-scheduling.
    docs = ./worktree-convention;
  };
}
