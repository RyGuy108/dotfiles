# Dotfiles

Configuration for my macOS development environment, including zsh, WezTerm, tmux, Starship, Vim, and Neovim.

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
