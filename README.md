# Development environment

This folder is the source for the current macOS shell, WezTerm, tmux, Starship,
Vim, and Neovim configuration. The existing symlinks remain in place. Claude
Code is the primary coding agent; Codex keeps its own model, plugin, and MCP
preferences and can use the shared engineering instructions and one shared
verification skill.

## Current machine

- macOS 26.6.2, Apple Silicon; Homebrew is installed under `/opt/homebrew`.
- `~/.zshrc`, `~/.vimrc`, `~/.tmux.conf`, `~/.wezterm.lua`,
  `~/.config/starship.toml`, and `~/.config/nvim` point here.
- Claude Code, Codex, GitHub CLI, WezTerm, Neovim, tmux, and Starship are installed.
- Nix 2.36 is installed. The committed `flake.lock` built successfully; on
  November 30, 2026, `/run/current-system` matched that build (generation 1).
- The current Homebrew inventory is in [Brewfile](Brewfile). It is a snapshot;
  `bootstrap.sh` never runs `brew bundle`.

## Safe setup and checks

```bash
cd ~/Documents/dotfiles
./scripts/backup.sh                    # private archives outside this folder
./scripts/bootstrap.sh                 # preview missing symlinks
./scripts/bootstrap.sh --link          # backs up, then links only absent paths
./scripts/install-agent-config.sh --apply  # backs up, then merges agent additions
./scripts/verify.sh
```

The agent installer adds a marked shared instruction block to existing global
Claude and Codex instructions, adds the Claude statusline to the existing JSON,
and links `evidence-verification`, `debugger`, and `independent-reviewer` only
where their names are unused. It does not replace existing settings, hooks,
plugins, MCP servers, skills, or agents.

## Nix activation

The flake pins exact Git commits for nixpkgs, nix-darwin, and Home Manager.
The lock file is committed. On a new machine, follow the current official Nix
installation instructions at <https://nixos.org/download/> and complete any
macOS administrator prompts yourself. Nix command and flakes features are
enabled per command here to avoid replacing existing Nix settings.

```bash
cd ~/Documents/dotfiles
nix --extra-experimental-features 'nix-command flakes' flake check
nix --extra-experimental-features 'nix-command flakes' build .#darwinConfigurations.macbook.system
# Review the build output and any proposed activation changes first.
sudo env NIX_CONFIG='experimental-features = nix-command flakes' ./result/sw/bin/darwin-rebuild switch --flake .#macbook
```

The macOS module leaves the existing Nix daemon installation alone and does
not manage Homebrew or the live dotfile symlinks. Home Manager currently adds
CLI packages. On Linux, `nix build .#homeConfigurations.linux.activationPackage`
checks the portable user package configuration; the Linux profile has not been
tested on a Linux host.

## Maintenance and recovery

`./scripts/update.sh --apply` backs up and updates `flake.lock` after input
revisions in `flake.nix` change. Run `./scripts/verify.sh` afterward. Update the
Brewfile intentionally with `brew bundle dump --file Brewfile --force`; this
only records packages. Install from it only after reviewing the entries.

Backups live under `~/Documents/dotfiles-backups/<timestamp>/` with mode 700.
They contain configuration and may contain private settings, so keep them
local. Each backup has checksum files and two archives. To restore one:

```bash
./scripts/rollback.sh ~/Documents/dotfiles-backups/TIMESTAMP --restore
```

Rollback first backs up the current state, then restores the selected
archives. If Nix has been activated, use nix-darwin generations to roll back
system packages separately: `darwin-rebuild --list-generations` and
`sudo darwin-rebuild --rollback`.

## Repository layout

- `flake.nix`, `hosts/`, `nix/`: pinned package and host configuration.
- `agents/AGENTS.md`: shared engineering rules; `agents/templates/` is a
  project instruction starter.
- `agents/claude/`: additive statusline configuration.
- `agents/skills/`: small skills absent from the current installed inventory.
- `scripts/`: backup, link, agent merge, verification, update, and rollback.
- `docs/SETUP_STATUS.md`: audit results and remaining setup decisions.

Never commit credentials, live `~/.claude/settings.json`, or live
`~/.codex/config.toml`. They can contain account-specific values. The
repository stores only safe, additive configuration.
