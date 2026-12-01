#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
if [[ ${1:-} == --help ]]; then
  printf 'Usage: %s [--link]\nDefault: show planned links. --link: back up, then create missing links only.\n' "$0"
  exit 0
fi
if [[ $# -gt 1 || ( $# -eq 1 && $1 != --link ) ]]; then
  printf 'Unknown option. Run %s --help\n' "$0" >&2; exit 2
fi

sources=(zshrc vimrc tmux.conf wezterm.lua starship.toml nvim)
targets=("$HOME/.zshrc" "$HOME/.vimrc" "$HOME/.tmux.conf" "$HOME/.wezterm.lua" "$HOME/.config/starship.toml" "$HOME/.config/nvim")
if [[ ${1:-} == --link ]]; then
  "${root}/scripts/backup.sh"
fi
for i in "${!sources[@]}"; do
  source_path="$root/${sources[$i]}"
  target_path="${targets[$i]}"
  if [[ -L "$target_path" && $(realpath "$target_path") == "$source_path" ]]; then
    printf 'Already linked: %s\n' "$target_path"
  elif [[ -e "$target_path" || -L "$target_path" ]]; then
    printf 'Preserved existing path: %s\n' "$target_path"
  elif [[ ${1:-} == --link ]]; then
    mkdir -p "$(dirname "$target_path")"
    ln -s "$source_path" "$target_path"
    printf 'Linked: %s\n' "$target_path"
  else
    printf 'Would link: %s -> %s\n' "$target_path" "$source_path"
  fi
done
printf 'Nix installation and activation are separate steps; see README.md.\n'
