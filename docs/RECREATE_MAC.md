# Recreate this environment on another Apple Silicon Mac

The Mac profile currently targets the username `ryanshankar` and the path
`~/Documents/dotfiles`. For another username, edit the `username` value in
`flake.nix` before activation. The setup leaves account credentials, SSH keys,
API keys, and private agent settings outside Git.

## Transfer the repository

The repository is available on GitHub. On the new Mac, run:

```bash
mkdir -p ~/Documents
git clone https://github.com/RyGuy108/dotfiles.git ~/Documents/dotfiles
cd ~/Documents/dotfiles
```

Review the repository before adding private configuration; its current GitHub
remote is public. Keep API keys and live agent settings outside Git.

## Install the two package managers

Install Homebrew from <https://brew.sh/> and Nix from
<https://nixos.org/download/>. These installers may require administrator
prompts. Open a new terminal, then verify `brew --version` and `nix --version`.
The Nix installer owns its daemon; the nix-darwin profile does not replace it.

## Apply the captured environment

```bash
cd ~/Documents/dotfiles
./scripts/bootstrap-mac.sh --check
./scripts/bootstrap-mac.sh --apply
```

The check can report missing apps and agent CLIs on a new Mac; `--apply`
installs those after verifying that Homebrew and Nix are present.

`--apply` first creates a private backup. It installs missing shell plugins,
WezTerm, the font, Node, Claude Code, and Codex CLI; builds the pinned Nix
system; asks for an administrator password during nix-darwin activation;
merges shared agent instructions without replacing private settings; restores
the enabled Claude plugin set; and runs verification. Home Manager manages the
six dotfile links and backs up conflicting pre-existing targets. The complete Brewfile
is an inventory, not an automatic upgrade plan.

Sign in to Claude Code, Codex, and GitHub CLI separately. Authentication and
account-specific MCP configuration are intentionally excluded from the repo.
Restart Claude Code after plugin restoration.

For the three selected Codex coding skills that come from Claude sources,
follow [Coding skills shared with Codex](CODING_SKILLS.md). The main bootstrap
does not install these third-party skill copies.

After signing in to GitHub CLI, recreate the optional Herdr and First Mate
workflow with `./scripts/install-orchestration.sh --apply`. It prepares a
separate Research Atlas clone and No Mistakes gate without changing the main
project checkout. Run `./scripts/install-orchestration.sh --check` to verify it.

## Verify and recover

```bash
./scripts/verify.sh
./scripts/bootstrap-mac.sh --check
git status --short
```

Open WezTerm and Neovim to test visual appearance, pane shortcuts, the
Neo-tree sidebar, and the F6 runner. A same-Mac isolated-home test covers
bootstrap links and agent configuration; an actual second-Mac activation still
needs to be tested when that machine is available.

Use `darwin-rebuild --list-generations` and `sudo darwin-rebuild --rollback`
for system generations. Use `scripts/rollback.sh BACKUP_DIRECTORY --restore`
for files. Both backup archives and Home Manager's `.before-home-manager`
copies, when created, preserve the prior dotfiles.
