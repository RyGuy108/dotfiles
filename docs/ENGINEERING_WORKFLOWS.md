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

The shared Claude and Codex instructions choose this route in every project:
run declared `.agentic/checks.toml` checks when present, then apply the
`change-gate` review and evidence criteria for material work. When the requested
delivery is a PR, the agent checks whether No Mistakes can run in that repository
and initializes its local gate on demand if needed. The user does not run setup
commands for each project. No Mistakes then owns review, push, PR creation, and
CI monitoring; its evidence counts for the change gate without a second review
cycle. First Mate owns that gate when it dispatched the task. A repository
without a supported origin or viable CI policy uses the ordinary change-gate
and PR path, with the limitation reported. Local-only work does not create a
gate or a PR, and missing CI checks are never treated as green.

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

## Herdr and First Mate

`Brewfile.agentic` declares Herdr and Treehouse; the installer pins the AXI
tools required by First Mate. `scripts/install-orchestration.sh --apply` backs up settings,
installs the tools, merges their agent hooks, and prepares a private First Mate
home at `~/.local/state/firstmate`. Its source lives at
`~/.local/share/firstmate` at the commit named in the installer. Research Atlas
is registered with First Mate's `no-mistakes-prod-only` policy: product work
uses the deeper No Mistakes pipeline, while internal work may use direct PRs.
Automatic PR merging is off. The existing project checkout is untouched;
First Mate has its own clone and No Mistakes gate.

In WezTerm, run `herdr` to attach to its persistent terminal. Start Claude Code
or Codex in its panes; Herdr shows which agent is working, idle, or blocked.
Run `~/Documents/dotfiles/scripts/start-firstmate.sh` in one Herdr pane to
launch the supervisor. It can then dispatch Research Atlas tasks into Treehouse
worktrees and supervise them in Herdr. `Ctrl+B`, then `Q` detaches without
stopping the panes. Run `herdr` again to reattach. Your existing tmux setup
remains available separately. The Herdr skill is linked into both agents and
only controls panes when the agent itself is running inside Herdr.

The local check runner remains useful for ordinary single-agent changes. Use
First Mate when a task has independent parts or needs supervision over a long
run. GNHF is not installed; the bounded task brief and the agents' built-in
goal tracking cover measurable stop conditions without another daemon.

| Task shape | Use |
| --- | --- |
| Small change in one repository | Claude Code or Codex, then the project check runner and `change-gate` for material work. |
| Complex UI or architecture decision | Lavish for a reviewable plan before implementation. |
| Product change needing deep independent verification | First Mate with Research Atlas's No Mistakes policy. |
| Several independent tasks | First Mate, Herdr, and Treehouse worktrees. |
| Long single task | Fill in `TASK_BRIEF.md` with measurable success and stop conditions. |
