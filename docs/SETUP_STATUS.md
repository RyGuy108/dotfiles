# Setup status

## Completed in this folder

- Archived the original dotfiles and active shell, editor, Claude, and Codex
  configuration before editing. The initial backup is
  `~/Documents/dotfiles-backups/20261130-203005`.
- Inspected the existing symlinks, terminal/editor settings, Homebrew packages,
  and the keys of the live Claude and Codex settings.
- Kept the current Rosé Pine Moon terminal theme, opacity, window size,
  Neo-tree width, four-space indentation, F6 runner, tmux shortcuts, Starship
  prompt, shell aliases, and existing agent plugins/skills intact.
- Added a pinned Nix flake for Apple Silicon macOS and a portable Linux Home
  Manager profile. Nix 2.36 is installed, `flake.lock` is committed, the flake
  check and macOS build passed, and generation 1 matches the build output.
- Added a Homebrew inventory, shared engineering instructions, a Claude
  statusline, diagnosis and review subagents, a verification skill, and
  reversible setup scripts.
- Merged the shared instructions and statusline into the existing live agent
  files after a second backup. Verified that all prior Claude settings keys
  and values remained unchanged.
- Activated generation 2, which declares the six live dotfile links through
  Home Manager and adds `fastfetch`. All six still resolve to this folder.
- Added a core new-Mac app manifest, an agent plugin manifest and restore
  check, a one-command bootstrap after package-manager installation, a
  worktree helper, and an on-demand Lavish skill.
- Tested bootstrap links and agent merge twice in an isolated home directory.
  A real second Mac has not yet been available for activation testing.

## Existing integrations and tool choices

Claude already has hooks for session, prompt, tool, compaction, subagent, and
stop events, plus 15 enabled plugins. Codex already has 15 plugin entries and
configured MCP servers. The installed skill trees contain many overlapping
planning, debugging, review, security, and browser skills. Copying them into
this repository would make updates and ownership ambiguous. The new
`evidence-verification` skill covers the local evidence reporting convention;
the existing installed skills remain available.

The pinned Lavish AXI skill is linked to Claude and Codex, and its CLI help was
tested. Browser testing can use existing browser control without enabling the
currently disabled Claude browser-use plugin. A native Git worktree helper was
tested in an isolated repository. Herdr, Treehouse, No Mistakes, and First Mate
are now installed as an optional orchestration path. Research Atlas is
registered in First Mate with a separate clone and a No Mistakes gate. Its
read-only bootstrap and dependency checks pass. A real dispatched First Mate
task has not yet been run. GNHF remains uninstalled; the task brief and
built-in goal tracking cover bounded work.

## Remaining checks and choices

1. Exercise WezTerm and Neovim interactively after setup changes. Static checks
   cannot prove GUI rendering, keybindings, or live editor behavior.
2. Transfer the Git bundle and run the bootstrap on a real second Mac when one
   is available. The isolated-home test cannot cover system installer prompts.
3. On a Linux host, build and activate the Linux Home Manager profile after
   setting the correct username and home directory in `flake.nix`.
