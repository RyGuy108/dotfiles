#!/usr/bin/env bash
set -euo pipefail
umask 077

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
source_dir="$HOME/.local/share/firstmate"
home_dir="$HOME/.local/state/firstmate"
project_dir="$home_dir/projects/research-atlas"
firstmate_commit=8bfcc8832d002f6d864d0ecd1454b2ee41f96808
no_mistakes_version=v1.106.1
no_mistakes_sha256=3105ae3ffd9f5f6dc27674302dcd126a89ba9c23d43ecb8be5e266ac52f1472c
export PATH="$HOME/.local/bin:$PATH"

usage() {
  printf 'Usage: %s [--check|--apply]\n' "$0" >&2
  exit 2
}
mode=${1:---check}
[[ $# -le 1 && ( "$mode" == --check || "$mode" == --apply ) ]] || usage

if [[ "$mode" == --apply ]]; then
  [[ $(uname -s) == Darwin && $(uname -m) == arm64 ]] || {
    printf 'This installer targets an Apple Silicon Mac.\n' >&2
    exit 1
  }
  "$root/scripts/backup.sh"
  brew bundle --file "$root/Brewfile.agentic"
  npm install -g gh-axi@0.1.52 chrome-devtools-axi@0.1.46 tasks-axi@0.2.6 quota-axi@0.1.70 lavish-axi@0.1.100

  if ! command -v no-mistakes >/dev/null 2>&1; then
    temp_dir=$(mktemp -d)
    trap 'rm -rf "$temp_dir"' EXIT
    archive="$temp_dir/no-mistakes.tar.gz"
    curl -fsSL "https://github.com/kunchenguid/no-mistakes/releases/download/$no_mistakes_version/no-mistakes-$no_mistakes_version-darwin-arm64.tar.gz" -o "$archive"
    printf '%s  %s\n' "$no_mistakes_sha256" "$archive" | shasum -a 256 -c -
    tar xzf "$archive" -C "$temp_dir" no-mistakes
    mkdir -p "$HOME/.no-mistakes/bin" "$HOME/.local/bin"
    install -m 755 "$temp_dir/no-mistakes" "$HOME/.no-mistakes/bin/no-mistakes"
    if [[ ! -e "$HOME/.local/bin/no-mistakes" && ! -L "$HOME/.local/bin/no-mistakes" ]]; then
      ln -s "$HOME/.no-mistakes/bin/no-mistakes" "$HOME/.local/bin/no-mistakes"
    fi
    no-mistakes daemon restart
  fi

  if [[ ! -e "$source_dir" ]]; then
    mkdir -p "$(dirname "$source_dir")"
    git clone https://github.com/kunchenguid/firstmate.git "$source_dir"
    git -C "$source_dir" reset --hard "$firstmate_commit"
  fi
  mkdir -p "$home_dir/config" "$home_dir/data" "$home_dir/projects"
  chmod 700 "$home_dir" "$home_dir/config" "$home_dir/data" "$home_dir/projects"
  if [[ ! -e "$home_dir/config/backend" ]]; then
    printf 'herdr\n' > "$home_dir/config/backend"
  fi
  if [[ ! -e "$project_dir" ]]; then
    git clone https://github.com/RyGuy108/research-atlas.git "$project_dir"
  fi
  registry="$home_dir/data/projects.md"
  if [[ ! -f "$registry" ]] || ! grep -q '^- research-atlas \[' "$registry"; then
    printf '%s\n' '- research-atlas [no-mistakes-prod-only] - Research paper discovery and evaluation workspace (added 2026-11-30)' >> "$registry"
  fi
  if ! git -C "$project_dir" remote get-url no-mistakes >/dev/null 2>&1; then
    (cd "$project_dir" && no-mistakes init)
  fi

  gh-axi setup hooks
  chrome-devtools-axi setup hooks
  lavish-axi setup hooks
  herdr integration install claude
  herdr integration install codex
  "$root/scripts/install-agent-config.sh" --apply
fi

brew list --formula herdr treehouse >/dev/null
for tool in gh-axi chrome-devtools-axi tasks-axi quota-axi lavish-axi no-mistakes jq claude; do
  command -v "$tool" >/dev/null || { printf 'Missing: %s\n' "$tool" >&2; exit 1; }
done
[[ -f "$source_dir/AGENTS.md" && -f "$project_dir/AGENTS.md" ]] || {
  printf 'First Mate or its Research Atlas project is missing.\n' >&2
  exit 1
}
[[ $(cat "$home_dir/config/backend") == herdr ]] || {
  printf 'First Mate is not configured for Herdr.\n' >&2
  exit 1
}
diagnostics=$(FM_HOME="$home_dir" FM_BACKEND=herdr FM_BOOTSTRAP_DETECT_ONLY=1 FM_BOOTSTRAP_NETWORK=skip "$source_dir/bin/fm-bootstrap.sh")
if [[ -n "$diagnostics" ]]; then
  printf '%s\n' "$diagnostics" >&2
  exit 1
fi
FM_HOME="$home_dir" "$source_dir/bin/fm-project-mode.sh" research-atlas
(cd "$project_dir" && no-mistakes doctor)
herdr config check
herdr integration status | grep -E '^(claude|codex): current'
printf 'First Mate and Herdr are ready. Run %s/scripts/start-firstmate.sh inside Herdr.\n' "$root"
