#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
if [[ ${1:-} != --apply || $# -ne 1 ]]; then
  printf 'Usage: %s --apply\nAdds shared instructions, statusline, and missing skill links after a backup.\n' "$0"
  exit 0
fi
"$root/scripts/backup.sh"
python3 - "$root" <<'PY'
import json
import pathlib
import sys

root = pathlib.Path(sys.argv[1])
home = pathlib.Path.home()
shared = (root / "agents/AGENTS.md").read_text().strip()
start = "<!-- dotfiles shared instructions begin -->"
end = "<!-- dotfiles shared instructions end -->"
block = f"{start}\n{shared}\n{end}"
for target in (home / ".claude/CLAUDE.md", home / ".codex/AGENTS.md"):
    target.parent.mkdir(parents=True, exist_ok=True)
    old = target.read_text() if target.exists() else ""
    if start in old and end in old:
        before, rest = old.split(start, 1)
        _, after = rest.split(end, 1)
        updated = before.rstrip() + "\n\n" + block + after
    else:
        updated = old.rstrip() + "\n\n" + block + "\n"
    if updated != old:
        target.write_text(updated)
        print(f"Updated {target}")

target = home / ".claude/settings.json"
settings = json.loads(target.read_text()) if target.exists() else {}
desired = json.loads((root / "agents/claude/settings.json").read_text())
desired["statusLine"]["command"] = desired["statusLine"]["command"].replace(
    "__DOTFILES_ROOT__", str(root)
)
if settings.get("statusLine") != desired["statusLine"]:
    settings["statusLine"] = desired["statusLine"]
    target.write_text(json.dumps(settings, indent=2, ensure_ascii=False) + "\n")
    print(f"Added statusLine to {target}")

# Shared skills are linked only where a name is free. Existing skills and plugins win.
for name in ("evidence-verification", "lavish", "project-memory", "change-gate", "herdr"):
    source = root / "agents/skills" / name
    for folder in (home / ".claude/skills", home / ".agents/skills"):
        folder.mkdir(parents=True, exist_ok=True)
        dest = folder / name
        if not dest.exists() and not dest.is_symlink():
            dest.symlink_to(source, target_is_directory=True)
            print(f"Linked {dest}")

for name in ("debugger", "independent-reviewer"):
    source = root / "agents/claude/agents" / f"{name}.md"
    folder = home / ".claude/agents"
    folder.mkdir(parents=True, exist_ok=True)
    dest = folder / source.name
    if not dest.exists() and not dest.is_symlink():
        dest.symlink_to(source)
        print(f"Linked {dest}")
PY
