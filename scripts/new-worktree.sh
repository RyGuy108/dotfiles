#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 || ! $1 =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
  printf 'Usage: %s NAME [REPOSITORY]\nNAME: lowercase letters, numbers and hyphens.\n' "$0" >&2
  exit 2
fi
name=$1
repo=${2:-.}
root=$(git -C "$repo" rev-parse --show-toplevel)
target="$(dirname "$root")/$(basename "$root")-$name"
branch="codex/$name"
if [[ -e "$target" ]]; then
  printf 'Worktree path already exists: %s\n' "$target" >&2
  exit 1
fi
git -C "$root" worktree add -b "$branch" "$target" HEAD
printf 'Worktree: %s\nBranch: %s\n' "$target" "$branch"
