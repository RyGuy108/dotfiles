#!/usr/bin/env bash
set -euo pipefail

source_dir="$HOME/.local/share/firstmate"
home_dir="$HOME/.local/state/firstmate"
if [[ ! -f "$source_dir/AGENTS.md" || ! -f "$home_dir/config/backend" ]]; then
  printf 'First Mate is not configured. Run ~/Documents/dotfiles/scripts/install-orchestration.sh --apply first.\n' >&2
  exit 1
fi
export PATH="$HOME/.local/bin:$PATH"
export FM_HOME="$home_dir"
cd "$source_dir"
exec claude "$@"
