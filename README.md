# Development environment

This folder is the source for the current macOS shell, WezTerm, tmux, Starship,
Vim, and Neovim configuration. The existing symlinks remain in place. Claude
Code is the primary coding agent; Codex keeps its own model, plugin, and MCP
preferences and can use the shared engineering instructions and skills.

## Current machine

- macOS 26.6.2, Apple Silicon; Homebrew is installed under `/opt/homebrew`.
- `~/.zshrc`, `~/.vimrc`, `~/.tmux.conf`, `~/.wezterm.lua`,
  `~/.config/starship.toml`, and `~/.config/nvim` point here.
- Claude Code, Codex, GitHub CLI, WezTerm, Neovim, tmux, and Starship are installed.
- Nix 2.36 is installed. Generation 2 is active and Home Manager owns the six
  existing dotfile links while they still resolve to this folder.
- [Brewfile](Brewfile) is a full inventory, while
  [Brewfile.core](Brewfile.core) records the Homebrew pieces needed by a new
  Mac. The bootstrap installs only missing core dependencies.

## Safe setup and checks

```bash
cd ~/Documents/dotfiles
./scripts/backup.sh                    # private archives outside this folder
./scripts/bootstrap.sh                 # preview missing symlinks
./scripts/bootstrap.sh --link          # backs up, then links only absent paths
./scripts/install-agent-config.sh --apply  # backs up, then merges agent additions
./scripts/bootstrap-mac.sh --check     # check this Mac's core prerequisites
./scripts/verify.sh
```

The agent installer adds a marked shared instruction block to existing global
Claude and Codex instructions, adds the Claude statusline to the existing JSON,
and links `evidence-verification`, `project-memory`, `change-gate`, `lavish`,
`herdr`, `debugger`, and `independent-reviewer` only
where their names are unused. It does not replace existing settings, hooks,
plugins, MCP servers, skills, or agents. The enabled external Claude plugin IDs
and their marketplace sources are recorded under `agents/claude/` and checked
by `scripts/restore-claude-plugins.py --check`.

[Coding skill sources](docs/CODING_SKILLS.md) records the upstream repositories
behind the current Claude skills, the skills Codex already shares, and the
small set installed separately for Codex.

## Agent orchestration

The optional [orchestration setup](docs/ENGINEERING_WORKFLOWS.md#herdr-and-first-mate)
adds Herdr for visible agent sessions and First Mate for supervised parallel
tasks. Run `./scripts/install-orchestration.sh --check` to verify it, or
`--apply` to recreate it on this Mac. Launch Herdr in WezTerm, then run
`./scripts/start-firstmate.sh` in a Herdr pane.

## Nix activation

The flake pins exact Git commits for nixpkgs, nix-darwin, and Home Manager.
Home Manager now declares the six active dotfile links. It uses links back to
this folder, so editing these files remains immediately visible. Conflicting
existing paths are kept with the `.before-home-manager` suffix. Private
backup archives are also made before activation.

On another Apple Silicon Mac, follow [the recreation guide](docs/RECREATE_MAC.md).
Nix command and flakes features are enabled per command here to preserve
existing Nix settings.

```bash
cd ~/Documents/dotfiles
nix --extra-experimental-features 'nix-command flakes' flake check
nix --extra-experimental-features 'nix-command flakes' build .#darwinConfigurations.macbook.system
# Review the generated system and current dotfile backup first.
sudo ./scripts/activate-mac.sh
```

The macOS module leaves the existing Nix daemon and Homebrew installations
alone. On Linux, `nix build .#homeConfigurations.linux.activationPackage`
checks the portable user package configuration; the Linux profile has not been
tested on a Linux host.

The Nix lock pins exact package inputs. Homebrew casks and Claude marketplace
plugins are restored by name and may resolve to newer releases on another Mac.

## Maintenance and recovery

For a project with `.agentic/checks.toml`, run
`./scripts/verify-project.py --project /path/to/project`. It runs each declared
check with a timeout and writes a private JSON summary and logs under
`~/.local/state/agentic-verification/`. Use `--only CHECK` to rerun one check.
The [engineering workflow guide](docs/ENGINEERING_WORKFLOWS.md) explains how
to add project instructions and use the verification evidence in reviews.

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
- `agents/skills/`: small verification and visual review skills.
- `scripts/`: backup, link, agent merge, verification, update, and rollback.
- `docs/RECREATE_MAC.md`: transfer and bootstrap steps for a new Mac.
- `docs/ENGINEERING_WORKFLOWS.md`: worktree, browser, and visual review workflows.
- `docs/SETUP_STATUS.md`: audit results and remaining setup decisions.

Never commit credentials, live `~/.claude/settings.json`, or live
`~/.codex/config.toml`. They can contain account-specific values. The
repository stores only safe, additive configuration.
