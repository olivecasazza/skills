# First arg: the defining flake's `self` (unused here).
_:
# Second arg: module args from evalModules.
{ riglib, ... }:
{
  config.riglets.rex = {
    meta = {
      description = "Rex terminal multiplexer CLI — manage sessions, tabs, and panes; run, split, and inspect terminal blocks; control connected Rex apps and remote hosts";
      intent = "playbook";
      whenToUse = [
        "When running inside a Rex session and asked to open a new tab, split a pane, or run a command beside the current one"
        "When asked to show a diff, run tests, start a dev server, or tail logs in a separate pane"
        "When inspecting a terminal's output, checking whether a command finished, or waiting on a background job"
        "When reaching another host with `-S`, copying files with `rex cp`, or forwarding a port"
      ];
      keywords = [
        "rex"
        "multiplexer"
        "pane"
        "terminal"
        "tmux"
        "ssh"
        "session"
      ];
      # Upstream is pre-1.0 (preview builds); the CLI surface may still move.
      status = "draft";
      # The installed rex version this guide's text was captured from — see
      # riglets/rex/SKILL.md's provenance comment. Bump when re-capturing.
      version = "0.1.0-preview.27";
    };

    # Pure docs riglet, like worktree-convention: SKILL.md lives on disk (not
    # inline) so rigup symlinks the directory as one skill (discovery is
    # non-recursive per skill). No `tools`: the skill drives the `rex` binary
    # itself, which is vendor-installed (not packaged in nixpkgs) — see
    # SKILL.md's provenance note for why this is a snapshot, not a pinned
    # upstream import like dagster-expert.nix.
    docs = ./rex;
  };
}
