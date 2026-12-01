---
name: project-memory
description: Create or refresh concise project instructions and architecture memory from an existing repository. Use when onboarding a project or when implementation changes make its memory stale.
---

# Project memory

Inspect the repository's existing instructions, README, manifests, source entry
points, and test commands. Create a short root `AGENTS.md` with work commands
and a `PROJECT_MEMORY.md` for architecture, decisions, and observed pitfalls.
Use the templates in `~/Documents/dotfiles/agents/templates/` as a shape, not
as text to leave unfilled. Keep facts tied to files or successful commands;
label decisions whose rationale is unknown instead of inventing one. Preserve
existing instructions and merge rather than overwrite. Update memory when a
change actually alters the documented architecture or checks.
