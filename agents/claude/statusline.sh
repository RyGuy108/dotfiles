#!/usr/bin/env bash
# Claude Code provides one JSON object on stdin. Keep statusline output short.
set -u
input=$(cat)
if ! command -v jq >/dev/null 2>&1; then
  printf 'Claude\n'
  exit 0
fi
jq -r '
  [(.model.display_name // .model.id // "Claude"),
   ((.workspace.current_dir // .cwd // "") | split("/") | last),
   (if .context_window.used_percentage? then "ctx " + (.context_window.used_percentage | tostring) + "%" else empty end)]
  | map(select(. != "")) | join(" · ")
' <<<"$input" 2>/dev/null || printf 'Claude\n'
