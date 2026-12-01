# Coding skills shared with Codex

Claude and Codex already discover the engineering skills in `~/.agents/skills`.
Those include `change-gate`, `evidence-verification`, `project-memory`,
`herdr`, `lavish`, `no-mistakes`, `impeccable`, `security-audit`, `rederive`,
and `find-skills`. Do not install a second copy of those into Codex.

Three additional skills are installed under `~/.codex/skills` on this Mac:

| Codex skill | Claude source | Upstream | Reason |
| --- | --- | --- | --- |
| `graphify` | Direct Claude skill | [Graphify-Labs/graphify](https://github.com/Graphify-Labs/graphify/tree/v0.9.119) | Query a persistent codebase graph when structural questions justify building one. |
| `domain-modeling` | Matt Pocock plugin | [mattpocock/skills](https://github.com/mattpocock/skills/tree/v1.3.1/skills/engineering/domain-modeling) | Keep project terminology and consequential decisions precise. |
| `codebase-design` | Matt Pocock plugin | [mattpocock/skills](https://github.com/mattpocock/skills/tree/v1.3.1/skills/engineering/codebase-design) | Design module interfaces and seams during architecture work. |

To recreate these three after the main bootstrap, install `graphifyy` version
`0.9.119` with `uv tool install graphifyy==0.9.119` (install `uv` first if
needed), then run:

```bash
graphify install --platform codex
python3 ~/.codex/skills/.system/skill-installer/scripts/install-skill-from-github.py \
  --repo mattpocock/skills --ref v1.3.1 --method git \
  --path skills/engineering/domain-modeling skills/engineering/codebase-design
```

The installer refuses to replace an existing Matt Pocock skill directory.
Check existing copies before rerunning it. The Graphify command updates only
its own Codex skill directory; it leaves Codex settings and global instructions
alone.

## Other installed Claude skill sources

These repositories were identified from the installed plugin manifests or
marketplace Git remotes. No additional Codex copy was installed from these
sources because the relevant capability is already present, Claude-specific,
specialized, or too broad to add globally. BugHunter is installed but currently
disabled in Claude. Claude-mem has not completed its onboarding.

| Claude source | GitHub repository |
| --- | --- |
| Superpowers | [obra/superpowers](https://github.com/obra/superpowers) |
| Everything Claude Code | [affaan-m/ECC](https://github.com/affaan-m/ECC) |
| BugHunter | [elementalsouls/Claude-BugHunter](https://github.com/elementalsouls/Claude-BugHunter) |
| Karpathy guidelines | [forrestchang/andrej-karpathy-skills](https://github.com/forrestchang/andrej-karpathy-skills) |
| Academic research | [Imbad0202/academic-research-skills](https://github.com/Imbad0202/academic-research-skills) |
| Taste | [Leonxlnx/taste-skill](https://github.com/Leonxlnx/taste-skill) |
| UI UX Pro Max | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) |
| Humanizer | [blader/humanizer](https://github.com/blader/humanizer) |
| Claude-mem | [thedotmack/claude-mem](https://github.com/thedotmack/claude-mem) |
| Official Claude plugins | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |
| Browser Use | [browser-use/browser-use](https://github.com/browser-use/browser-use) |
| Caveman | [akramsystems/caveman](https://github.com/akramsystems/caveman) |

The direct `agent-reach` skill comes from
[Panniantong/Agent-Reach](https://github.com/Panniantong/Agent-Reach).
The shared `impeccable` and `no-mistakes` skills originate from
[pbakaus/impeccable](https://github.com/pbakaus/impeccable) and
[kunchenguid/no-mistakes](https://github.com/kunchenguid/no-mistakes).
The dotfiles-owned skills and instructions live in this repository. Some
direct skills have no verified upstream repository; this list does not assign
one by guesswork. Audio and video skill packs are excluded.
