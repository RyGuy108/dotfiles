# Engineering workflows

## Isolated coding work

Run `scripts/new-worktree.sh topic /path/to/repository` to create a sibling
worktree on `codex/topic`. Work there, then review the diff and run that
repository's checks. To remove a finished worktree, use
`git -C /path/to/repository worktree remove /path/to/repository-topic`.
Worktree creation does not copy uncommitted edits from the original checkout.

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
