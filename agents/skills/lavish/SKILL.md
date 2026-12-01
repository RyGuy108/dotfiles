---
name: lavish
description: Make an HTML review page with Lavish when a plan, comparison, or diagram benefits from visual annotation and feedback.
---

# Lavish review page

Use the audited `lavish-axi` 0.1.100 CLI on demand. Read its current help and
the relevant playbook before creating a page:

```bash
npx -y lavish-axi@0.1.100 --help
npx -y lavish-axi@0.1.100 playbook
```

Create the HTML artifact in the requested project, open it with the CLI, and
use its feedback loop. Do not publish or share the page unless the user asks.
If the CLI is unavailable, provide the HTML file without a review session.

Source: https://github.com/kunchenguid/lavish-axi at commit
`952b80866d6076773667e1b2ff2abe22eb79fd97` (MIT). The npm package is
pinned above; update the pin only after reviewing a newer release.
