#!/usr/bin/env bash
set -euo pipefail
if [[ $# -ne 2 || $2 != --restore ]]; then
  printf 'Usage: %s BACKUP_DIRECTORY --restore\nRestores archived dotfiles and active config paths after backing up the current state.\n' "$0"
  exit 2
fi
backup=$1
[[ -f "$backup/SHA256SUMS" ]] || { printf 'Missing backup manifest\n' >&2; exit 1; }
(cd "$backup" && shasum -a 256 -c SHA256SUMS)
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
"$root/scripts/backup.sh"
tar -xpf "$backup/dotfiles.tar" -C "$HOME/Documents"
tar -xpf "$backup/active-configs.tar" -C "$HOME"
printf 'Restored backup: %s\n' "$backup"
