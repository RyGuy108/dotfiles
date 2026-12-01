---
name: change-gate
description: Verify a completed code change before a pull request or handoff using project checks, independent review, user-facing evidence, and CI status when available.
---

# Change gate

Read the project's instructions and the user's acceptance criteria. Inspect
the diff and confirm the change is isolated on a branch or worktree when that
improves safety. Run `~/Documents/dotfiles/scripts/verify-project.py` if the
project has `.agentic/checks.toml`; otherwise run its documented checks.

For a material change, use an independent reviewer with a fresh view of the
diff and surrounding code. Resolve concrete findings, then rerun only checks
affected by the fixes. Exercise the actual user flow for user-facing work and
record what was observed. Include the private evidence report path, review
findings, and any unverified behavior in the handoff or PR. If a PR exists,
check its CI and mergeability before calling it ready. Never publish logs or
screenshots that contain credentials or private user data.
