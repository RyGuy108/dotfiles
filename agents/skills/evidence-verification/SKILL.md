---
name: evidence-verification
description: Verify a completed code or configuration change with focused checks and report what was observed. Use when asked to validate a change or provide release evidence.
---

# Evidence verification

Start from the behavior the user expects. Inspect the change and choose the smallest set of checks that can prove it, including a live flow when one is available. Record exact commands and observed results. If a check cannot run, state the missing dependency and the exact command to run later. Distinguish passing checks from untested behavior. For recurring failures, suggest a focused automated guard.
