# skills

Portable [Agent Skills](https://agentskills.io) — `SKILL.md` folders that work in Claude
Code, Codex, Cursor, Gemini CLI, VS Code / GitHub Copilot, OpenCode, and any other
spec-compliant agent.

Every skill here is written to be **agent-agnostic**: no host-specific tools assumed, no
runtime network access, no package installs.

---

## Skills

| Skill | What it does |
| --- | --- |
| [**nice-diagram**](nice-diagram/) | Builds a polished, self-contained visual web page — a one-pager, visual explainer, or landing page — designed fresh for its subject, theme-aware, shipped as one HTML file with zero external dependencies. |

Each skill has its own README with full install steps, prerequisites, and usage.

---

## Prerequisites

| Requirement | Notes |
| --- | --- |
| An agent that supports Agent Skills | See [compatibility](#agent-compatibility) below |
| `git` | To clone this repo (or download the ZIP instead) |
| `bash` | Only if you use `install.sh`; manual `cp` works everywhere |

Individual skills may add their own prerequisites — check that skill's README. As of
today, none of the skills here require anything beyond the ability to write files.

---

## Install

### Quickest path

Clone, then run the installer for the skill you want:

```bash
git clone https://github.com/xzho2604/skills.git
cd skills
./install.sh nice-diagram
```

That installs into `~/.agents/skills/` (read by Codex, Cursor, Gemini CLI, VS Code, and
OpenCode) **and** `~/.claude/skills/` (read by Claude Code) — which covers every major
agent.

```bash
./install.sh --list                  # show available skills
./install.sh nice-diagram --all      # also write every agent-specific directory
./install.sh nice-diagram --project  # install into ./.agents/skills for one repo
./install.sh nice-diagram --agent cursor --agent gemini
./install.sh nice-diagram --dry-run
```

### Manual install

A skill is just a folder. Copy it where your agent looks:

```bash
mkdir -p ~/.agents/skills
cp -R nice-diagram ~/.agents/skills/
```

### Agent compatibility

| Agent | Personal (global) skills dir | Project skills dir |
| --- | --- | --- |
| **Claude Code** | `~/.claude/skills/` | `.claude/skills/` |
| **OpenAI Codex** | `~/.agents/skills/` | `.agents/skills/` |
| **Cursor** | `~/.agents/skills/`, `~/.cursor/skills/` | `.agents/skills/`, `.cursor/skills/` |
| **Gemini CLI** | `~/.agents/skills/`, `~/.gemini/skills/` | `.agents/skills/`, `.gemini/skills/` |
| **VS Code / GitHub Copilot** | `~/.agents/skills/`, `~/.copilot/skills/` | `.agents/skills/`, `.github/skills/` |
| **OpenCode** | `~/.agents/skills/`, `~/.config/opencode/skills/` | `.agents/skills/`, `.opencode/skills/` |

`~/.agents/skills/` is the emerging cross-agent convention and is the single best place to
install. Codex, Cursor, Gemini CLI, VS Code, and OpenCode additionally read Claude's
`~/.claude/skills/` for compatibility, so either location covers most setups — but
`~/.agents/` is the more future-proof one.

Other agents supporting the format (Amp, Goose, OpenHands, Roo Code, Kiro, Junie, Factory,
Letta, Tabnine, and ~40 more) are listed in the
[Agent Skills client showcase](https://agentskills.io/clients); check your agent's own
skills docs for its directory.

### Verify

```bash
ls ~/.agents/skills/*/SKILL.md
```

Then ask your agent to *"list your available skills"*. Most agents read the skills
directory at session start — restart the session if a new skill does not appear.

---

## Repo layout

```
skills/
├── README.md          # this file
├── LICENSE
├── install.sh         # cross-agent installer
└── <skill-name>/
    ├── SKILL.md       # required: YAML frontmatter + instructions
    ├── README.md      # install, prerequisites, usage for this skill
    ├── references/    # optional: docs loaded on demand
    ├── scripts/       # optional: executable helpers
    └── assets/        # optional: templates, images
```

---

## Contributing a skill

1. Create `<skill-name>/SKILL.md` with valid frontmatter:

   ```yaml
   ---
   name: skill-name          # required; lowercase, hyphens, ≤64 chars, must match the folder name
   description: What it does and when to use it.   # required; ≤1024 chars
   license: MIT              # optional
   compatibility: …          # optional; environment requirements
   metadata:                 # optional; arbitrary key/values
     version: "1.0.0"
   ---
   ```

2. Add a `README.md` in the skill folder covering **prerequisites**, **install**, and
   **usage** — that is the file people read before installing.
3. Keep `SKILL.md` under ~500 lines. Move detail into `references/`; agents load those
   only when needed.
4. Do not assume host-specific tools. If a skill can use one when present (a publishing
   tool, a built-in design skill), treat it as an optional enhancement with a documented
   fallback.
5. Validate against the spec:

   ```bash
   npx skills-ref validate ./<skill-name>
   ```

---

## Reference

- [Agent Skills specification](https://agentskills.io/specification)
- [Client showcase — agents that support the format](https://agentskills.io/clients)
- [Claude Code skills docs](https://code.claude.com/docs/en/skills)
- [Codex skills docs](https://developers.openai.com/codex/skills/)
- [Cursor skills docs](https://cursor.com/docs/context/skills)
- [Gemini CLI skills docs](https://geminicli.com/docs/cli/skills/)
- [VS Code agent skills docs](https://code.visualstudio.com/docs/copilot/customization/agent-skills)
- [OpenCode skills docs](https://opencode.ai/docs/skills/)

## License

MIT — see [LICENSE](LICENSE).
