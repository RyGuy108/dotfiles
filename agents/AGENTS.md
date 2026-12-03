# Engineering instructions

- Read repository instructions and the current implementation before editing.
- For a bug fix, reproduce the failure first when practical. Define the expected behavior and verification before editing.
- Preserve existing user configuration and make a restorable backup before changing live settings.
- After editing, run relevant checks. Exercise user-facing flows in a running app when available.
- If `.agentic/checks.toml` exists, run `~/Documents/dotfiles/scripts/verify-project.py` from the project root and report its private evidence path.
- For material changes, use the `change-gate` review and evidence criteria before calling a PR ready. Check review findings and CI. Reuse equivalent evidence from a No Mistakes run instead of repeating its review and checks.
- When the task calls for a PR, prefer No Mistakes in any repository with a supported `origin` and a viable CI or trusted `no_ci` policy. If the repository is not initialized, run `no-mistakes init` yourself as part of the task; never make the user do one-time setup. Follow the No Mistakes skill's branch, commit, and decision-gate rules through PR and CI. If First Mate or another agent owns an active run, let that owner drive it instead of starting a second run.
- If No Mistakes cannot work for that repository, use `change-gate` and the repository's normal PR process; report the reason and verify CI. Never treat absent CI checks as passing. Do not invoke or initialize No Mistakes for local-only work, and do not merge a PR unless the user authorized the merge.
- Report the checks, their results, and any remaining gaps.
- Use the existing Git author and committer configuration. Do not add AI attribution to commits or pull requests.
- For repeated defects, add a focused automated check when it catches the underlying mistake.
