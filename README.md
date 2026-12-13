# Dotfiles

Configuration for my macOS development environment, including zsh, WezTerm, tmux, Starship, Vim, and Neovim.

## See it run

These were captured on Linux, so nothing here activates nix-darwin or installs Homebrew; the scripts ran against a throwaway `HOME`.

![Diagram of how the Homebrew, Nix and agent parts of this repo reach the home directory](docs/images/how-it-fits.png)

This is a diagram, drawn from `flake.nix`, `nix/home.nix`, `Brewfile.core` and `scripts/`.

1. **One entry point:** `bootstrap-mac.sh --apply` backs up, installs the Homebrew items, builds and activates the Nix profile, merges agent config, and runs `verify.sh`.
2. **Nix path:** the flake pins its inputs, nix-darwin applies `hosts/macbook`, and Home Manager installs the CLI packages.
3. **Six links:** Home Manager links six config paths back into this checkout, so edits apply without copying.
4. **Agent config:** `install-agent-config.sh --apply` merges shared instructions and links skills without replacing private settings.
5. **Without Nix:** `bootstrap.sh` previews or creates the same six links.

![Terminal: bootstrap.sh previewing, creating and re-checking the six links in a temporary home directory](docs/images/bootstrap-links.png)

1. **Preview:** with no flag, the script only reports which links it would create.
2. **Existing files kept:** a `.vimrc` that already exists is left alone.
3. **Backup first:** `--link` runs `backup.sh` and prints where the backup went before linking.
4. **Idempotent:** a second run reports every link as already in place.

![Terminal: verify-project.py running three declared checks against this repo and writing an evidence log](docs/images/verify-project.png)

1. **Declared checks:** a project lists its checks in `.agentic/checks.toml` (here: shell syntax of `scripts/*.sh`, the Claude settings JSON, and this repo's unit tests).
2. **Per-check result:** each check passes or fails with its run time and a private log file.
3. **Evidence:** a `summary.json` records every command, exit code and log path.
4. **Log contents:** the unit-test log shows this repo's 3 tests passing.

Reproduce with `HOME=$(mktemp -d) ./scripts/bootstrap.sh` and `python3.12 scripts/verify-project.py --project PATH`.

## How it fits together

[`flake.nix`](flake.nix) pins the Nix inputs and exposes an Apple Silicon profile under [`hosts/macbook`](hosts/macbook). nix-darwin handles the system configuration. Home Manager links the six user configuration paths back to this checkout, so edits to those files take effect without copying them. [`Brewfile.core`](Brewfile.core) records the Homebrew dependencies for a fresh Mac. [`agents/`](agents) holds optional shared instructions and tool configuration for Claude Code and Codex.

## Set up a Mac

Clone to `~/Documents/dotfiles`, the path used by the Mac profile. If your macOS username differs, edit `username` in [`flake.nix`](flake.nix) before activation. Run these checks from the checkout.

```bash
./scripts/bootstrap-mac.sh --check
./scripts/bootstrap.sh
```

The first command checks prerequisites. The second previews which links are missing. For a new machine, follow the [Mac recreation guide](docs/RECREATE_MAC.md) for installing dependencies, building the pinned configuration, and activating it with backups. The [engineering workflow guide](docs/ENGINEERING_WORKFLOWS.md) covers the optional agent setup and project verification scripts.

There is also a [Linux Home Manager profile](hosts/linux) for portable user packages. It is untested on a Linux host.

## Keyboard shortcuts

The [keybindings reference](docs/KEYBINDINGS.md) lists the shortcuts for WezTerm, tmux, Neovim, Vim and zsh, and explains which program catches a key when they're nested.
