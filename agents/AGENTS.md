# Engineering instructions

- Read repository instructions and the current implementation before editing.
- For a bug fix, reproduce the failure first when practical. Define the expected behavior and verification before editing.
- Preserve existing user configuration and make a restorable backup before changing live settings.
- After editing, run relevant checks. Exercise user-facing flows in a running app when available.
- If `.agentic/checks.toml` exists, run `~/Documents/dotfiles/scripts/verify-project.py` from the project root and report its private evidence path.
- For material changes, use the `change-gate` workflow before calling a PR ready; check its CI and review findings.
- Report the checks, their results, and any remaining gaps.
- Use the existing Git author and committer configuration. Do not add AI attribution to commits or pull requests.
- For repeated defects, add a focused automated check when it catches the underlying mistake.
