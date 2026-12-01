# Engineering workflows

## Isolated coding work

Run `scripts/new-worktree.sh topic /path/to/repository` to create a sibling
worktree on `codex/topic`. Work there, then review the diff and run that
repository's checks. To remove a finished worktree, use
`git -C /path/to/repository worktree remove /path/to/repository-topic`.
Worktree creation does not copy uncommitted edits from the original checkout.

## Project onboarding and change gate

Use `agents/templates/PROJECT_AGENTS.md` and `PROJECT_MEMORY.md` to capture
project-specific commands, architecture, and observed pitfalls. Confirm every
statement against the repository before filling them in; preserve existing
instructions. Put repeatable commands in `.agentic/checks.toml`, following
`agents/templates/PROJECT_CHECKS.toml`. Each `argv` is a direct command with
arguments, not a shell expression. The runner requires Python 3.12 or newer.

```bash
~/Documents/dotfiles/scripts/verify-project.py --project /path/to/project
~/Documents/dotfiles/scripts/verify-project.py --project /path/to/project --only backend-pytest
```

The runner exits nonzero if any check fails or times out. It records the Git
revision, branch, dirty state, command results, and private logs under
`~/.local/state/agentic-verification/`. Check logs can contain test data or
secrets, so keep that directory private and share a summary of results in a
review. For a material change, use the `change-gate` skill to inspect the diff,
get an independent review, run the project checks, and exercise the affected
user flow. CI still runs independently on a pull request.

## Bounded autonomous work

For a long task, fill in `agents/templates/TASK_BRIEF.md` before starting. Set
an objective, observable success criteria, stop conditions, and a branch or
worktree. Use the coding agent's built-in goal or task tracking to work from
that brief. This provides a stopping rule without an always-on orchestrator.

## Browser verification

For user-facing web changes, start the application's local development server,
open the affected route in an available browser automation tool, exercise the
changed flow at desktop and narrow widths, and record the visible result and
console errors. Keep screenshots with the project only when they help review.
The current Claude `browser-use` plugin is installed but disabled; do not
change that preference just to run a generic check. Codex has browser control
available when a task requires it. Test credentials stay outside this repo.

## Visual planning

The pinned `lavish` skill is linked into both agent skill directories. It
starts only when an agent uses it for a specific visual artifact. Its local
browser feedback loop does not require an always-on hook or MCP server.

## Larger orchestration tools

Treehouse, Herdr, First Mate, GNHF, and No Mistakes are intentionally not part
of the bootstrap. Git worktrees, tmux, existing Claude subagents, and the
verification scripts already cover the immediate workflow. Install a larger
framework when a concrete project needs its additional behavior, then review
its source, requested permissions, and interaction with existing hooks.
The reviewed projects were [Treehouse](https://github.com/kunchenguid/treehouse),
[Herdr](https://github.com/herdrdev/herdr),
[First Mate](https://github.com/kunchenguid/firstmate),
[GNHF](https://github.com/kunchenguid/gnhf), and
[No Mistakes](https://github.com/kunchenguid/no-mistakes).
