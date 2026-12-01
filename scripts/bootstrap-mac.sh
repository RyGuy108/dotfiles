#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
mode=${1:---check}
if [[ $# -gt 1 || ( "$mode" != --check && "$mode" != --apply ) ]]; then
  printf 'Usage: %s [--check|--apply]\n' "$0" >&2
  exit 2
fi
if [[ $(uname -s) != Darwin || $(uname -m) != arm64 ]]; then
  printf 'This profile targets an Apple Silicon Mac.\n' >&2
  exit 1
fi
if [[ "$root" != "$(realpath "$HOME/Documents/dotfiles")" ]]; then
  printf 'Clone the repository to %s/Documents/dotfiles before activation.\n' "$HOME" >&2
  exit 1
fi
if [[ $(id -un) != ryanshankar ]]; then
  printf 'This flake targets user ryanshankar. Update the username in flake.nix for this Mac first.\n' >&2
  exit 1
fi

missing=0
need() {
  if "$@" >/dev/null 2>&1; then
    printf 'Ready: %s\n' "$*"
  else
    printf 'Missing: %s\n' "$*"
    missing=$((missing + 1))
  fi
}
have_agent() {
  command -v "$1" >/dev/null 2>&1 || [[ -x "$HOME/.local/bin/$1" ]]
}
need command -v brew
need command -v nix
need brew list --formula zsh-autosuggestions
need brew list --formula zsh-syntax-highlighting
need brew list --cask font-jetbrains-mono-nerd-font
need test -d /Applications/WezTerm.app
need have_agent claude
need have_agent codex
if [[ "$mode" == --check ]]; then
  printf 'Missing prerequisites or apps: %d\n' "$missing"
  exit "$missing"
fi
if ! command -v brew >/dev/null 2>&1 || ! command -v nix >/dev/null 2>&1; then
  printf 'Install Homebrew and Nix using their official instructions, then rerun.\n' >&2
  exit 1
fi

"$root/scripts/backup.sh"
for formula in zsh-autosuggestions zsh-syntax-highlighting node; do
  if ! brew list --formula "$formula" >/dev/null 2>&1; then
    brew install "$formula"
  fi
done
if [[ ! -d /Applications/WezTerm.app ]]; then
  brew install --cask wezterm
fi
if ! brew list --cask font-jetbrains-mono-nerd-font >/dev/null 2>&1 &&
   ! compgen -G "$HOME/Library/Fonts/JetBrainsMonoNerdFont*" >/dev/null; then
  brew install --cask font-jetbrains-mono-nerd-font
fi

cd "$root"
nix --extra-experimental-features 'nix-command flakes' flake check --no-write-lock-file
nix --extra-experimental-features 'nix-command flakes' build .#darwinConfigurations.macbook.system --no-write-lock-file
sudo env NIX_CONFIG='experimental-features = nix-command flakes' ./result/sw/bin/darwin-rebuild switch --flake .#macbook
if ! have_agent claude; then
  brew install --cask claude-code
fi
if ! have_agent codex; then
  npm install -g @openai/codex@0.171.0
fi
"$root/scripts/install-agent-config.sh" --apply
if have_agent claude; then
  "$root/scripts/restore-claude-plugins.py" --apply
fi
"$root/scripts/verify.sh"

if ! have_agent claude || ! have_agent codex; then
  printf 'Install Claude Code and Codex CLI from their official sources, then authenticate them. See README.md.\n' >&2
  exit 3
fi
