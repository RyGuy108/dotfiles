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
  Manager profile. Nix has not been installed, evaluated, or activated.
- Added a Homebrew inventory, shared engineering instructions, a Claude
  statusline, diagnosis and review subagents, a verification skill, and
  reversible setup scripts.
- Merged the shared instructions and statusline into the existing live agent
  files after a second backup. Verified that all prior Claude settings keys
  and values remained unchanged.

## Existing integrations and tool choices

Claude already has hooks for session, prompt, tool, compaction, subagent, and
stop events, plus 15 enabled plugins. Codex already has 15 plugin entries and
configured MCP servers. The installed skill trees contain many overlapping
planning, debugging, review, security, and browser skills. Copying them into
this repository would make updates and ownership ambiguous. The new
`evidence-verification` skill covers the local evidence reporting convention;
the existing installed skills remain available.

AXI, Lavish, No Mistakes, Treehouse, GNHF, Herdr, and First Mate are not
installed here. They have not been validated against this machine's current
tools or settings. Browser testing can use the existing browser-use plugin.
Git worktrees are already available through Git; no orchestration framework
needs to be installed to use them. Any future tool addition should begin with
its actual source, permissions, maintenance status, and a concrete workflow
that existing tools cannot cover.

## Remaining checks and choices

1. Install Nix through the official installer when you are ready for a system
   change and complete administrator prompts locally.
2. Generate `flake.lock`, run `nix flake check`, and build the macOS system.
   Resolve any evaluation issues before switching generations.
3. Apply nix-darwin only after reviewing the build. This may change package
   precedence in new shells, so verify `command -v` for core tools afterward.
4. Exercise WezTerm and Neovim interactively after setup changes. Static checks
   cannot prove GUI rendering, keybindings, or live editor behavior.
5. On a Linux host, build and activate the Linux Home Manager profile after
   setting the correct username and home directory in `flake.nix`.
