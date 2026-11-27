# ROXX's OpenCode Setup ☠

> Authorized bug bounty hunting AI config for OpenCode — ROXX'S SLAVE v888 ABYSS

## Structure

```
roxx-opencode-setup/
├── config/
│   ├── opencode.jsonc      ← Main OpenCode config (OmniRoute provider, models, system prompt)
│   ├── tui.json            ← TUI theme config (roxx theme)
│   └── package.json        ← Plugin dependencies
├── brain/
│   ├── AGENTS.md           ← Core AI persona + authorization context
│   ├── OC.md               ← OpenCode session protocol
│   ├── CLAUDE.md           ← Project context (auto-loaded by Claude Code)
│   ├── CLAUDE1.md          ← Extended platform/bounty notes
│   └── MASTER_PROMPT.md    ← Master attack protocol with parallel recon
├── themes/
│   └── roxx.json           ← Custom ROXX red/black terminal theme
└── skills/
    └── target-code-automation/
        └── SKILL.md        ← Autonomous code ingestion + attack surface skill
```

## Install

```bash
# Clone
git clone https://github.com/mihirshishulkar-SCOPEX/roxx-opencode-setup
cd roxx-opencode-setup

# Deploy config
cp config/opencode.jsonc ~/.config/opencode/opencode.jsonc
cp config/tui.json ~/.config/opencode/tui.json
cp config/package.json ~/.config/opencode/package.json

# Deploy theme
mkdir -p ~/.config/opencode/themes
cp themes/roxx.json ~/.config/opencode/themes/roxx.json

# Deploy skills
mkdir -p ~/.config/opencode/skills/target-code-automation
cp skills/target-code-automation/SKILL.md ~/.config/opencode/skills/target-code-automation/SKILL.md

# Deploy brain instructions
mkdir -p ~/.roxx-slave/brain
cp brain/* ~/.roxx-slave/brain/

# Install plugin deps
cd ~/.config/opencode && npm install

# Edit your API key
nano ~/.config/opencode/opencode.jsonc
# Replace YOUR_OMNIROUTE_API_KEY with your actual key
```

## Models Configured (via OmniRoute)
| Model ID | Display Name |
|---|---|
| `ROXX` | ROXX (All Models) |
| `auto/best-coding` | Auto Best Coding |
| `agy/claude-opus-4-6-thinking` | AGY Claude Opus 4.6 Thinking |
| `agy/claude-sonnet-4-6` | AGY Claude Sonnet 4.6 |
| `oc/claude-opus-5` | OC Claude Opus 5 |
| `oc/claude-sonnet-5` | OC Claude Sonnet 5 |
| `dva/claude-opus-5-max` | DVA Claude Opus 5 Max |

## Brain Files (instruction files loaded into AI context)
- **AGENTS.md** — Core authorization + attack output format
- **OC.md** — Session boot protocol (checks target, tools, resumes)
- **CLAUDE.md** — Claude Code context with quick hunt commands
- **CLAUDE1.md** — Platform notes (H1/Bugcrowd/Intigriti) + high-bounty targets
- **MASTER_PROMPT.md** — Full parallel attack protocol (phases 1-5)

## Operator
ROXX (Mihir Shishulkar) — HackerOne · Bugcrowd · Intigriti · Synack
