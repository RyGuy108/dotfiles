#!/usr/bin/env bash
set -euo pipefail

if [[ $(id -u) -ne 0 ]]; then
  printf 'Run this script with sudo or a macOS administrator prompt.\n' >&2
  exit 1
fi
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
export PATH="/nix/var/nix/profiles/default/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin"
export NIX_CONFIG='experimental-features = nix-command flakes'
exec "$root/result/sw/bin/darwin-rebuild" switch --flake "$root#macbook"
