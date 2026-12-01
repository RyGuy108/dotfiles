#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
if [[ ${1:-} != --apply || $# -ne 1 ]]; then
  printf 'Usage: %s --apply\nBacks up current configuration, updates the Nix lock, then verifies.\n' "$0"
  exit 0
fi
if ! command -v nix >/dev/null 2>&1; then
  printf 'Nix is not installed. See README.md.\n' >&2; exit 1
fi
"$root/scripts/backup.sh"
cd "$root"
nix --extra-experimental-features 'nix-command flakes' flake update
"$root/scripts/verify.sh"
