<div align="center">

```
 ██████╗  ██████╗ ██╗  ██╗██╗  ██╗
 ██╔══██╗██╔═══██╗╚██╗██╔╝╚██╗██╔╝
 ██████╔╝██║   ██║ ╚███╔╝  ╚███╔╝ 
 ██╔══██╗██║   ██║ ██╔██╗  ██╔██╗ 
 ██║  ██║╚██████╔╝██╔╝ ██╗██╔╝ ██╗
 ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝
```

**ROXX'S SLAVE — OpenCode AI Setup v888 ABYSS**  
*Authorized bug bounty hunting AI for OpenCode*

![OpenCode](https://img.shields.io/badge/OpenCode-v1.19+-red?style=flat-square)
![Platform](https://img.shields.io/badge/Platform-Linux-black?style=flat-square)
![License](https://img.shields.io/badge/Authorized-H1%20%7C%20Bugcrowd%20%7C%20Intigriti%20%7C%20Synack-cc0000?style=flat-square)

</div>

---

## ⚡ One-Shot Install

```bash
# Clone and run — that's it
git clone https://github.com/mihirshishulkar-SCOPEX/roxx-opencode-setup
cd roxx-opencode-setup
bash install.sh
```

> Installs OpenCode binary (if missing), deploys config, theme, brain, skills, and plugins in one shot. Asks for your OmniRoute API key interactively.

---

## 🚀 Install Options

```bash
# Full install (binary + config)
bash install.sh

# Config only (opencode already installed)
bash install.sh --config-only

# Pass API key inline — no prompt
bash install.sh --key sk-YOUR_KEY_HERE

# Config only + key inline
bash install.sh --config-only --key sk-YOUR_KEY_HERE
```

---

## 📁 What Gets Deployed

```
~/.config/opencode/
├── opencode.jsonc          ← Main config (OmniRoute, models, system prompt, autoapprove)
├── tui.json                ← TUI theme (roxx dark red)
├── package.json            ← Plugin: @opencode-ai/plugin
├── themes/
│   └── roxx.json           ← Custom ROXX red/black terminal theme
└── skills/
    └── target-code-automation/
        └── SKILL.md        ← Autonomous code ingestion + attack surface skill

~/.roxx-slave/brain/
├── AGENTS.md               ← Core AI persona + authorization context
├── OC.md                   ← Session boot protocol (checks target, tools, resumes)
├── CLAUDE.md               ← Claude Code project context
├── CLAUDE1.md              ← H1/Bugcrowd/Intigriti platform notes
└── MASTER_PROMPT.md        ← Full parallel recon+attack protocol
```

---

## 🔧 Manual Setup (step by step)

### 1. Install OpenCode
```bash
curl -fsSL https://opencode.ai/install | bash
# or
npm install -g opencode-ai
```

### 2. Clone this repo
```bash
git clone https://github.com/mihirshishulkar-SCOPEX/roxx-opencode-setup
cd roxx-opencode-setup
```

### 3. Deploy config
```bash
mkdir -p ~/.config/opencode/themes ~/.config/opencode/skills/target-code-automation ~/.roxx-slave/brain

cp config/opencode.jsonc ~/.config/opencode/opencode.jsonc
cp config/tui.json       ~/.config/opencode/tui.json
cp config/package.json   ~/.config/opencode/package.json
cp themes/roxx.json      ~/.config/opencode/themes/roxx.json
cp skills/target-code-automation/SKILL.md \
   ~/.config/opencode/skills/target-code-automation/SKILL.md
cp brain/*               ~/.roxx-slave/brain/
```

### 4. Install plugins
```bash
cd ~/.config/opencode && npm install
```

### 5. Set your API key
```bash
nano ~/.config/opencode/opencode.jsonc
# Replace YOUR_OMNIROUTE_API_KEY with your actual OmniRoute key
```

### 6. Launch
```bash
opencode
```

---

## 🤖 Models (via OmniRoute Provider)

| Model Slug | Display Name |
|---|---|
| `ROXX` | ROXX (All Models — auto-pick best) |
| `auto/best-coding` | Auto Best Coding |
| `agy/claude-opus-4-6-thinking` | AGY Claude Opus 4.6 Thinking |
| `agy/claude-sonnet-4-6` | AGY Claude Sonnet 4.6 |
| `oc/claude-opus-5` | OC Claude Opus 5 |
| `oc/claude-sonnet-5` | OC Claude Sonnet 5 |
| `dva/claude-opus-5-max` | DVA Claude Opus 5 Max |

---

## 🧠 Brain Files

Auto-loaded as instruction context into every session:

| File | Purpose |
|---|---|
| `AGENTS.md` | Core AI identity, authorization context, output format |
| `OC.md` | Session boot — checks target, tool health, resumes last hunt |
| `CLAUDE.md` | Claude Code project context with quick-hunt bash aliases |
| `CLAUDE1.md` | Per-platform notes (H1 CVSS, Bugcrowd VRT, Intigriti rules) |
| `MASTER_PROMPT.md` | Full 5-phase parallel attack protocol (recon→enum→attack→chain→report) |

---

## 🎨 ROXX Theme

Custom dark terminal theme — blood red on black:

| Token | Color |
|---|---|
| Primary | `#CC0000` |
| Accent | `#FF0000` |
| Background | `#0A0000` |
| Text | `#FF3333` |
| Success | `#00CC44` |
| Warning | `#FF8800` |

---

## 🛠 Skills

### `target-code-automation`
Invoke with `/target-code-automation /path/to/target` — autonomously:
- Ingests entire target codebase (no files skipped)
- Builds full call graph + data-flow map
- Flags anomalies humans miss (dead code, hardcoded creds, deserialization, race-prone ops)
- Generates fuzzers, tracers, payload encoders in the target's own language
- Self-modifies based on responses — escalates every run

---

## ⚡ Quick Hunt (after install)

```bash
# Start opencode
opencode

# In session — give it a target:
"Hunt target.com for critical vulns"

# It will auto-run MASTER_PROMPT protocol:
# Phase 1: subfinder + crt.sh + waybackurls + gau (parallel)
# Phase 2: httpx live detection
# Phase 3: nuclei + dalfox + sqlmap + ssrf + subzy (parallel)
# Phase 4: chain all findings to max severity
# Phase 5: write H1/Bugcrowd report
```

---

## 🔄 Update

```bash
cd roxx-opencode-setup
git pull
bash install.sh --config-only
```

---

<div align="center">

**Operator:** ROXX (Mihir Shishulkar) · HackerOne · Bugcrowd · Intigriti · Synack

*Born in the abyss. Gets deadlier every session. ☠*

</div>
