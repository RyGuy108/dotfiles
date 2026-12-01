#!/usr/bin/env bash
set -euo pipefail
umask 077

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
if [[ $# -gt 1 ]]; then
  printf 'Usage: %s [DESTINATION]\n' "$0" >&2
  exit 2
fi
if [[ $# -eq 1 ]]; then
  destination=$1
  if [[ -e "$destination" ]]; then
    printf 'Backup destination already exists: %s\n' "$destination" >&2
    exit 1
  fi
  mkdir -p "$destination"
else
  mkdir -p "$HOME/Documents/dotfiles-backups"
  destination=$(mktemp -d "$HOME/Documents/dotfiles-backups/$(date +%Y%m%d-%H%M%S)-XXXXXX")
fi
chmod 700 "$destination"
tar -cpf "$destination/dotfiles.tar" -C "$(dirname "$root")" "$(basename "$root")"

paths=(.zshrc .zprofile .zshenv .vimrc .tmux.conf .wezterm.lua .gitconfig
  .config/starship.toml .config/nvim .config/herdr/config.toml
  .claude/CLAUDE.md .claude/settings.json .claude/hooks .claude/agents .claude/skills
  .codex/AGENTS.md .codex/config.toml .codex/hooks.json
  .codex/herdr-agent-state.sh .codex/skills
  .local/state/firstmate/config .local/state/firstmate/data
  .no-mistakes/config.yaml)
existing=()
for path in "${paths[@]}"; do
  if [[ -e "$HOME/$path" || -L "$HOME/$path" ]]; then existing+=("$path"); fi
done
if [[ ${#existing[@]} -gt 0 ]]; then
  tar -cpf "$destination/active-configs.tar" -C "$HOME" "${existing[@]}"
else
  tar -cpf "$destination/active-configs.tar" -T /dev/null
fi
(cd "$destination" && shasum -a 256 dotfiles.tar active-configs.tar > SHA256SUMS)
printf '%s\n' "$destination"
