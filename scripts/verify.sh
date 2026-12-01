#!/usr/bin/env bash
set -u
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
failures=0
check() {
  printf '\n$ %s\n' "$*"
  "$@" || failures=$((failures + 1))
}
check zsh -n "$root/zshrc"
check tmux -f "$root/tmux.conf" -L dotfiles-verify start-server \; show-options -g status-style \; kill-server
check starship explain --path "$root"
check python3 -m json.tool "$root/agents/claude/settings.json"
check python3 -m unittest discover -s "$root/tests" -p 'test_*.py'
for entry in '.zshrc:zshrc' '.vimrc:vimrc' '.tmux.conf:tmux.conf' '.wezterm.lua:wezterm.lua' '.config/starship.toml:starship.toml' '.config/nvim:nvim'; do
  target=${entry%%:*}
  source=${entry#*:}
  if [[ -e "$HOME/$target" || -L "$HOME/$target" ]]; then
    printf '\n$ resolve %s\n' "$HOME/$target"
    [[ $(realpath "$HOME/$target") == "$root/$source" ]] || failures=$((failures + 1))
  fi
done
if command -v nvim >/dev/null 2>&1; then
  check nvim --headless '+lua assert(vim.o.shiftwidth == 4); print("nvim indentation OK")' +qa
fi
if [[ -x /Applications/WezTerm.app/Contents/MacOS/wezterm ]]; then
  printf '\n$ WezTerm config load\n'
  /Applications/WezTerm.app/Contents/MacOS/wezterm --config-file "$root/wezterm.lua" ls-fonts --text abc >/dev/null || failures=$((failures + 1))
fi
for script in "$root"/scripts/*.sh "$root/agents/claude/statusline.sh"; do
  check bash -n "$script"
done
if command -v shellcheck >/dev/null 2>&1; then
  check shellcheck "$root"/scripts/*.sh "$root/agents/claude/statusline.sh"
fi
if command -v stylua >/dev/null 2>&1; then
  check stylua --check "$root/nvim" "$root/wezterm.lua"
fi
if command -v nix >/dev/null 2>&1; then
  check nix --extra-experimental-features 'nix-command flakes' flake check --no-write-lock-file "$root"
else
  printf '\nNix evaluation skipped: nix is not installed.\n'
fi
if [[ -x "$HOME/.local/bin/claude" ]] || command -v claude >/dev/null 2>&1; then
  check "$root/scripts/restore-claude-plugins.py" --check
fi
printf '\nVerification failures: %d\n' "$failures"
exit "$failures"
