# nice-diagram

Build a polished, self-contained visual web page that explains, pitches, or presents
something — designed fresh for its subject, theme-aware, and shipped as **one HTML file
with no external dependencies**.

Ask your agent for a *"nice diagram"*, a *"visual explainer"*, a *"one-pager"*, or
*"turn this into a page"*, and it produces a page that looks designed rather than
generated: a palette derived from the subject, real typographic hierarchy, hand-built
CSS diagrams, and light + dark themes done with equal care.

---

## Prerequisites

Very few — this skill is deliberately dependency-free.

| Requirement | Notes |
| --- | --- |
| An agent that supports Agent Skills | See the [compatibility table](#supported-agents) below |
| Ability to write files | The agent writes one `.html` file |
| A web browser | To view the result |

**Not required:** network access at runtime, Node/Python, any package install, any CDN,
any API key. The output is a single file that renders offline.

**Optional:** if your agent has a publish/artifact tool (for example Claude Code's
`Artifact` tool), the skill uses it to produce a shareable URL. Without one, you get a
local file path — the page is identical either way.

---

## Install

### The one-line install (recommended)

`~/.agents/skills/` is the cross-agent convention. Installing there makes the skill
available to **Codex, Cursor, Gemini CLI, VS Code / GitHub Copilot, and OpenCode** at once.

```bash
mkdir -p ~/.agents/skills
git clone --depth 1 https://github.com/xzho2604/skills.git /tmp/xz-skills
cp -R /tmp/xz-skills/nice-diagram ~/.agents/skills/
rm -rf /tmp/xz-skills
```

Claude Code reads `~/.claude/skills/` instead, so add:

```bash
mkdir -p ~/.claude/skills && cp -R ~/.agents/skills/nice-diagram ~/.claude/skills/
```

Or use the installer from the repo root, which handles every agent:

```bash
./install.sh nice-diagram            # installs to ~/.agents/skills + ~/.claude/skills
./install.sh nice-diagram --all      # every known agent-specific directory too
./install.sh nice-diagram --project  # into ./.agents/skills for this repo only
```

### Supported agents

Copy the `nice-diagram/` directory into whichever path your agent reads.

| Agent | Personal (global) | Project |
| --- | --- | --- |
| **Claude Code** | `~/.claude/skills/` | `.claude/skills/` |
| **OpenAI Codex** | `~/.agents/skills/` | `.agents/skills/` |
| **Cursor** | `~/.agents/skills/` or `~/.cursor/skills/` | `.agents/skills/` or `.cursor/skills/` |
| **Gemini CLI** | `~/.agents/skills/` or `~/.gemini/skills/` | `.agents/skills/` or `.gemini/skills/` |
| **VS Code / GitHub Copilot** | `~/.agents/skills/`, `~/.copilot/skills/` | `.agents/skills/`, `.github/skills/` |
| **OpenCode** | `~/.agents/skills/` or `~/.config/opencode/skills/` | `.agents/skills/` or `.opencode/skills/` |
| **Anything else spec-compliant** | check your agent's skills docs | — |

Cursor, Codex, Gemini CLI, VS Code, and OpenCode also read Claude's `~/.claude/skills/`
for compatibility, so a single Claude-style install often covers everything. `~/.agents/`
is the more future-proof choice.

### Per-agent notes

- **Codex** — skills are on by default. Disable per skill in `~/.codex/config.toml`:
  ```toml
  [[skills.config]]
  path = "~/.agents/skills/nice-diagram/SKILL.md"
  enabled = false
  ```
  Restart Codex after editing `config.toml`.
- **Gemini CLI** — discovered automatically. Manage with `/skills list`,
  `/skills disable nice-diagram`.
- **VS Code** — add non-standard locations via the `chat.agentSkillsLocations` setting.
- **Claude Code** — run `/skills` (or start a new session) to pick up a newly added skill.

### Verify the install

```bash
ls ~/.agents/skills/nice-diagram/SKILL.md
```

Then ask your agent: **"list your available skills"** — `nice-diagram` should appear. If
it does not, restart the agent session; most agents read the skills directory at startup.

---

## Use

Just describe what you want as a page. The skill triggers on phrasing like:

```
make me a nice diagram of how our auth flow works
turn this RFC into a one-pager
build a visual explainer for the onboarding funnel
make this shareable
```

You can also invoke it explicitly in agents that support slash-style invocation:

```
/nice-diagram explain our deployment pipeline
```

### What you get

One `.html` file, or a published URL if your agent supports artifacts. Either way:

- **Self-contained** — all CSS/JS inline, assets as `data:` URIs, zero network requests.
  It works offline, emails cleanly, and commits as a single file.
- **Theme-aware** — light and dark, honoring both `prefers-color-scheme` and an explicit
  `data-theme` toggle.
- **Responsive** — no horizontal body scroll; wide tables and diagrams scroll in place.
- **Accessible** — visible focus states, `prefers-reduced-motion` respected, text
  equivalents for diagrams.

### When *not* to use it

- A pure data chart or plot — use a charting/dataviz approach instead.
- Something that only needs a few sentences in the chat.

---

## What's in the skill

```
nice-diagram/
├── SKILL.md                          # the skill: process, rules, boundaries
├── README.md                         # this file
└── references/
    ├── design-fundamentals.md        # color, type, layout, motion, and the AI-slop list
    └── checklist.md                  # pre-delivery verification
```

The agent loads `SKILL.md` when the task matches, and pulls the `references/` files in
only when it needs them — so the skill costs ~100 tokens of context until it is actually
used.

---

## Notes on portability

The original version of this skill was Claude Code–specific: it delegated design guidance
to Claude Code's built-in `artifact-design` skill and assumed the `Artifact` publishing
tool existed. This version:

- carries its own design guidance in `references/design-fundamentals.md`, so it works in
  agents that have no equivalent built-in;
- treats publishing as optional, falling back to a local file path;
- still defers to a host's own design skill when one is available, if the host has a
  better-calibrated one.

---

## License

MIT — see [LICENSE](../LICENSE) at the repo root.
