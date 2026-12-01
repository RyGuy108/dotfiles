#!/usr/bin/env python3
"""Check or restore the source Mac's enabled Claude plugin set."""
import json
import pathlib
import shutil
import subprocess
import sys

root = pathlib.Path(__file__).resolve().parent.parent
apply = sys.argv[1:] == ["--apply"]
if sys.argv[1:] not in ([], ["--check"], ["--apply"]):
    raise SystemExit("Usage: restore-claude-plugins.py [--check|--apply]")
claude = shutil.which("claude") or str(pathlib.Path.home() / ".local/bin/claude")
if not pathlib.Path(claude).exists():
    raise SystemExit("Claude Code is missing; install it before restoring plugins.")


def cli_json(*args):
    return json.loads(subprocess.check_output([claude, *args], text=True))


desired = [
    line.strip()
    for line in (root / "agents/claude/plugins.txt").read_text().splitlines()
    if line.strip() and not line.startswith("#")
]
installed = {item["id"]: item for item in cli_json("plugin", "list", "--json")}
missing = [item for item in desired if item not in installed]
disabled = [item for item in desired if item in installed and not installed[item]["enabled"]]
print(f"Claude plugins: {len(desired) - len(missing) - len(disabled)} ready, "
      f"{len(missing)} missing, {len(disabled)} disabled")
if not apply:
    for item in missing:
        print(f"Missing: {item}")
    for item in disabled:
        print(f"Disabled: {item}")
    raise SystemExit(bool(missing or disabled))

subprocess.check_call([str(root / "scripts/backup.sh")])
marketplaces = {item["name"] for item in cli_json("plugin", "marketplace", "list", "--json")}
for line in (root / "agents/claude/marketplaces.tsv").read_text().splitlines():
    if not line.strip() or line.startswith("#"):
        continue
    name, source = line.split("\t", 1)
    if name not in marketplaces:
        subprocess.check_call([claude, "plugin", "marketplace", "add", source])
for item in missing:
    subprocess.check_call([claude, "plugin", "install", item])
for item in disabled:
    subprocess.check_call([claude, "plugin", "enable", item])
print("Restart Claude Code to load newly installed plugins.")
