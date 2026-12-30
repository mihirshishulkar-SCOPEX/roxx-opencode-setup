## 🚀 ONE-COMMAND INSTALL — clone & arm in 60 seconds

[![install](https://img.shields.io/badge/ONE--COMMAND_INSTALL-bash_install.sh-cc0000?style=for-the-badge&logo=gnubash)](https://github.com/mihirshishulkar-SCOPEX/roxx-opencode-setup)

```bash
git clone https://github.com/mihirshishulkar-SCOPEX/roxx-opencode-setup && \
  cd roxx-opencode-setup
bash prereq.sh     # separate command — installs ALL prerequisites
bash install.sh    # real install with auto error solving
```

> Plain **OpenCode** (no gateway, no proxy, no API key needed — built-in free models) · auto-downloads **everything**: OpenCode binary · full hunt toolchain (subfinder · httpx · nuclei · katana · ffuf · dalfox · sqlmap · gau · waybackurls · gf · qsreplace · subzy) · **ROXX Arsenal — 100,000 real `SKILL.md` skill folders** (incl. 98,734 CVE briefs) · **Titanium any-model hunt protocol** · `roxx-arsenal` / `roxx-cve` / `roxx-evolve` CLIs · theme · brain · live dashboard · and a **session that auto-opens every boot** (tmux `roxx` + cron `@reboot` + systemd user unit).

---

<div align="center">

```
 ██████╗  ██████╗ ██╗  ██╗██╗  ██╗
 ██╔══██╗██╔═══██╗╚██╗██╔╝╚██╗██╔╝
 ██████╔╝██║   ██║ ╚███╔╝  ╚███╔╝ 
 ██╔══██╗██║   ██║ ██╔██╗  ██╔██╗ 
 ██║  ██║╚██████╔╝██╔╝ ██╗██╔╝ ██╗
 ╚═╝  ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝
```

**ROXX'S SLAVE — OpenCode Full Setup v888 ABYSS**  
*Everything. One command. Fresh machine to fully armed in 60 seconds.*

![OpenCode](https://img.shields.io/badge/OpenCode-v1.19+-red?style=flat-square)
![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20macOS%20%7C%20WSL-black?style=flat-square)
![Auth](https://img.shields.io/badge/Auth-H1%20%7C%20Bugcrowd%20%7C%20Intigriti%20%7C%20Synack-cc0000?style=flat-square)
![Arsenal](https://img.shields.io/badge/Arsenal-100%2C000%20real%20SKILL.md%20skills-cc0000?style=flat-square)
![Protocol](https://img.shields.io/badge/Protocol-Titanium%20%C2%B7%20any%20model-cc0000?style=flat-square)
![CVE Vault](https://img.shields.io/badge/CVE%20Vault-453%2C800%20CVEs-cc0000?style=flat-square)

</div>

---

## ✅ Prerequisites — auto-installed by `install.sh` (or run separately)

`install.sh` now auto-installs **every** prerequisite when anything is missing (and self-fixes apt locks, dpkg state, DNS, nvm/Node failures). You can still pre-install them separately with:

```bash
git clone https://github.com/mihirshishulkar-SCOPEX/roxx-opencode-setup
cd roxx-opencode-setup
bash prereq.sh
```

What `prereq.sh` installs automatically:

- **apt packages:** `git curl wget ca-certificates tmux python3 python3-pip python3-venv build-essential jq unzip zip xz-utils gnupg lsb-release cron golang-go nmap sqlmap dnsutils iproute2`
- **Node.js 20 LTS + npm:** existing install → **nvm** (v0.39.7) → **NodeSource 20.x** → distro fallback, with retries and error solving
- **Go toolchain, pip sanity, PATH setup** persisted into `~/.bashrc` / `~/.zshrc`

After it finishes it verifies every tool and prints `ALL PREREQUISITES READY — now run: bash install.sh`.

> Both interactive and `--non-interactive` installs auto-run `prereq.sh --yes` when prerequisites are missing, then refresh `PATH` and continue installing everything.

### What the installer deletes + upgrades

Every install removes older ROXX script versions so you never have stale mixed scripts:

- `~/.roxx-slave/scripts/roxx-*` (banner, healer, starter, start, wrappers…)
- `~/.local/bin/roxx-*` and `/usr/local/bin/roxx-*` (arsenal, evolve, cve, agent, starter, heal, start, update)
- legacy gateway remnants (old gateway folder, bridge service, gateway aliases) if upgrading from an old setup
- the old `# ── ROXX'S SLAVE — aliases` block in `~/.bashrc` / `~/.zshrc` — stripped and re-appended fresh (with `roxx-starter`, `roxx-start`, `roxx-prereq`)
- `~/.config/opencode`, `~/.roxx-slave/brain`, `~/.agents` — backed up/kept per flags, then redeployed fresh

---

## ⚡ Install (normal OpenCode + auto error solving)

```bash
bash prereq.sh     # 1) separate prerequisites command (run it yourself)
bash install.sh    # 2) real install: plain OpenCode + self-healing errors
```

Everything installs automatically — nukes old setup, installs the normal **OpenCode** binary, plain OpenCode config (`model: opencode/deepseek-v4.1-flash-free`, free models handled by OpenCode itself — **no gateway, no proxy, no API key**), theme, brain, banner, hunt engine, and shell aliases.

**Auto error solving built into the installer:**
- `retry` wrapper on network/apt/npm/opencode installs (exponential backoff)
- stale apt/dpkg lock clearing + `dpkg --configure -a` + `apt-get -f install`
- DNS self-heal (writes `1.1.1.1` / `8.8.8.8` if resolution breaks)
- `npm cache clean --force` + plugin reinstall when `node_modules` is incomplete
- invalid/missing `opencode.jsonc` automatically restored from the repo config
- missing `roxx-agent` / incomplete arsenal re-copied automatically
- **AUTO-HEAL** step before verification: re-installs missing node/opencode, re-runs the mega healer non-interactively (including every missing hunt tool), then re-verifies
- global `ERR` trap writes failures to `~/.roxx-slave/install-errors.log`, clears locks/DNS, runs the healer, and tells you to resume with `bash install.sh --no-nuke`
- `cron` daemon auto-installed/enabled with `@reboot` session autostart + daily `roxx-healer.sh --no-ui` auto-repair + 6-hour release auto-update

### 🧭 Starter UI — looped inside the repair script

The **ROXX Starter UI** is embedded in `scripts/roxx-healer.sh` and loops until you quit, so it works for everyone with no extra setup:

```bash
roxx-heal      # run full repair pass and exit (never loops)
roxx-starter   # open Starter UI explicitly (no repair pass)
```

Menu options:
1. **Launch roxx-agent** — Kali WSL operator console (backed by OpenCode engine)
2. **Launch OpenCode** — coding agent with ROXX theme
3. **Hunt a target** — runs `hunt.sh <domain>`
4. **Repair everything now** — re-runs the mega healer, returns to menu
5. **ROXX status** — engine, tools, arsenal count, findings
6. **Start live dashboard** — target live-log dashboard
7. **Check for updates** — `install.sh --autoupdate`
8. **q** — quit

The menu is **opt-in only** (`--ui` / `roxx-starter` / `ROXX_UI=1`). `roxx-heal` and all installer/cron healer calls repair and exit — no UI loop on low-end, headless, or background systems. Low-RAM (<2GB) / 1-CPU systems automatically enable `--lite` mode (serialized Go builds, skipped heavy apt/nuclei updates, fast banner). Override with `ROXX_FORCE_HEAVY=1 roxx-heal`.

---

## 🚀 Install Options

```bash
# Prerequisites (separate command — installs all system prerequisites + Node 20 + Go)
bash prereq.sh

# Full install — nukes old + installs normal OpenCode & everything (auto-heals errors)
bash install.sh

# Config only — opencode already installed, just deploy ROXX config
bash install.sh --config-only

# Skip wiping old setup / skip hunt toolchain
bash install.sh --no-nuke
bash install.sh --no-tools

# Unattended install (auto-installs all prerequisites when deps are missing)
bash install.sh --non-interactive
```

---

## 📦 What Gets Installed

```
~/.config/opencode/
├── opencode.jsonc                      ← Plain OpenCode config (free model, system prompt, autoapprove)
├── tui.json                            ← TUI theme pointer → roxx
├── package.json                        ← @opencode-ai/plugin dependency
├── node_modules/                       ← Auto-installed by installer
├── themes/
│   └── roxx.json                       ← Blood-red on black terminal theme
└── skills/
    └── target-code-automation/
        ├── SKILL.md                    ← Autonomous code ingestion + attack surface skill
        └── engine.py                   ← Self-modifying analysis engine (ingest → map → probe → mutate)

~/.roxx-slave/
├── brain/
│   ├── AGENTS.md                       ← Core AI identity, auth context, output format
│   ├── OC.md                           ← Session boot protocol (checks target, tools, resumes)
│   ├── CLAUDE.md                       ← Claude Code project context
│   ├── CLAUDE1.md                      ← Platform notes (H1/Bugcrowd/Intigriti rules)
│   ├── MASTER_PROMPT.md                ← 5-phase parallel recon → enum → attack → chain → report
│   └── TITANIUM_PROTOCOL.md            ← Any-model elite hunt loop (evidence-first, chain-to-P1)
├── arsenal/                            ← 100,000 real Agent Skills (skills/<skill-name>/SKILL.md)
│   ├── manifest.json                   ← every skill: name, id, category, tags, summary, file
│   ├── PROTOCOL.md                     ← full Titanium Protocol
│   └── skills/<skill-name>/SKILL.md    ← cve-* · cwe-* · wstg-* · owasp-* · payload-* · stack-* · workflow-* · titanium-hunt-protocol · roxx-arsenal-navigator
└── scripts/
    ├── roxx-banner                     ← 14-phase boot animation (matrix rain → war cry)
├── roxx-healer.sh                  ← Mega auto-healer (fixes 14 failure classes; opt-in Starter UI)
├── roxx-starter                    ← opens Starter UI directly
├── roxx-heal                       ← repair + Starter UI loop
├── roxx-start                      ← plain OpenCode launcher in tmux
└── hunt.sh                         ← 25-phase autonomous bug bounty engine

/usr/local/bin/ (or ~/.local/bin/)
├── opencode                            ← Interceptor: banner + theme + serialized managed-service preflight (auto-moves off a busy port)
├── roxx-start                          ← plain OpenCode launcher (tmux session `roxx`)
├── roxx-arsenal                        ← search/show/activate the 100,000-skill arsenal
├── roxx-evolve                         ← self-evolving CVE learner (CISA KEV + NVD → new SKILL.md)
├── roxx-cve                            ← offline CVE vault search (453,800 CVEs)
└── roxx-prereq                         ← re-run prerequisite installer (bash prereq.sh)

~/findings/                             ← Pre-created output directory
    ├── {critical,high,medium,recon,chains,js,params,screenshots}/
    └── dashboard/                      ← Per-target live hunt dashboard
        ├── start_dashboard.sh          ←   auto-picks port from 8911, serves live.html
        └── live.html                   ←   auto-refreshing hunt control page

~/go/bin/ + $BIN_DIR/                   ← Hunt toolchain, ALL auto-downloaded
    └── subfinder httpx nuclei katana ffuf dalfox waybackurls gau anew gf qsreplace subzy sqlmap ...

~/roxx-opencode-setup/                  ← Persistent clone of this repo = "the session"
└── autostart: tmux session `roxx` auto-opens on boot
    (cron @reboot + systemd user unit; no per-shell hook) — attach with: tmux attach -t roxx
```

---

## 🔧 Manual Step-by-Step

<details>
<summary>Expand if you want to do it manually</summary>

### 1. Install OpenCode
```bash
curl -fsSL https://opencode.ai/install | bash
# or
npm install -g opencode-ai
```

### 2. Clone
```bash
git clone https://github.com/mihirshishulkar-SCOPEX/roxx-opencode-setup
cd roxx-opencode-setup
```

### 3. Config
```bash
mkdir -p ~/.config/opencode/themes \
         ~/.config/opencode/skills/target-code-automation \
         ~/.roxx-slave/{brain,scripts} \
         ~/findings/{critical,high,medium,recon,chains}

cp config/opencode.jsonc ~/.config/opencode/opencode.jsonc
cp config/tui.json       ~/.config/opencode/tui.json
cp config/package.json   ~/.config/opencode/package.json
cp themes/roxx.json      ~/.config/opencode/themes/roxx.json
cp skills/target-code-automation/SKILL.md \
   ~/.config/opencode/skills/target-code-automation/SKILL.md
cp skills/target-code-automation/engine.py \
   ~/.config/opencode/skills/target-code-automation/engine.py
cp brain/*               ~/.roxx-slave/brain/
mkdir -p ~/findings/dashboard
cp dashboard/*           ~/findings/dashboard/
```

### 3b. Hunt toolchain (all auto-downloaded by `install.sh`; manual = go install)
```bash
export GOPATH="$HOME/go" GOBIN="$GOPATH/bin" PATH="$PATH:$GOBIN"
go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest   # + httpx, nuclei, katana, ffuf, dalfox,
go install github.com/tomnomnom/waybackurls@latest                          #   gau, anew, gf, qsreplace, subzy
apt-get install -y git tmux jq sqlmap nmap python3-pip
```

### 3c. Session clone + autostart (open every boot)
```bash
git clone https://github.com/mihirshishulkar-SCOPEX/roxx-opencode-setup ~/roxx-opencode-setup
mkdir -p ~/.roxx-slave/scripts && cp session/open-session.sh ~/.roxx-slave/scripts/ && chmod +x ~/.roxx-slave/scripts/open-session.sh
( crontab -l 2>/dev/null; echo "@reboot $HOME/.roxx-slave/scripts/open-session.sh" ) | crontab -
bash ~/.roxx-slave/scripts/open-session.sh     # starts tmux:roxx now; attach with: tmux attach -t roxx
```

### 4. Scripts
```bash
cp scripts/roxx-banner    ~/.roxx-slave/scripts/roxx-banner
cp scripts/roxx-healer.sh ~/.roxx-slave/scripts/roxx-healer.sh
cp scripts/hunt.sh        ~/.roxx-slave/scripts/hunt.sh
chmod +x ~/.roxx-slave/scripts/*

# Banner accessible system-wide
sudo cp scripts/roxx-banner /usr/local/bin/roxx-banner
sudo chmod +x /usr/local/bin/roxx-banner

# OpenCode wrapper (banner + theme + managed-service port guard)
# install.sh pins the real binary automatically; for manual installs:
sed "s|__ROXX_REAL_OC__|$HOME/.opencode/bin/opencode|g" scripts/opencode-wrapper.sh | sudo tee /usr/local/bin/opencode >/dev/null
sudo chmod +x /usr/local/bin/opencode
```

### 5. Plugins
```bash
cd ~/.config/opencode && npm install
```

### 6. No API key needed
`config/opencode.jsonc` is a plain OpenCode config using OpenCode's built-in free model (`opencode/deepseek-v4.1-flash-free`). OpenCode manages auth itself — no gateway, no key.

### 7. Shell aliases
```bash
echo '
alias hunt="bash $HOME/.roxx-slave/scripts/hunt.sh"
alias roxx-heal="bash $HOME/.roxx-slave/scripts/roxx-healer.sh"
alias roxx-starter="bash $HOME/.roxx-slave/scripts/roxx-healer.sh --ui"
alias roxx-banner="bash $HOME/.roxx-slave/scripts/roxx-banner"
alias roxx-start="bash $HOME/.roxx-slave/scripts/roxx-start"
export OPENCODE_THEME=roxx
' >> ~/.bashrc && source ~/.bashrc
```

### 8. Launch
```bash
opencode
```

</details>

---

## 🤖 Models (normal OpenCode)

`config/opencode.jsonc` is a plain OpenCode config — no gateway, no provider block, no key:

```jsonc
"model": "opencode/deepseek-v4.1-flash-free",
"small_model": "opencode/hy4-flash-free"
```

| Free model (built into OpenCode) | Notes |
|---|---|
| `opencode/deepseek-v4.1-flash-free` | default — strong coding/reasoning, no key |
| `opencode/hy4-flash-free` | fast small model |
| `opencode/big-pickle` | alternate free model |
| `opencode/nemotron-3.5-lightning-free` | alternate free model |

Switch anytime in OpenCode (`/models`) or in `roxx-agent` → **[2] AI Engine** (ROXX Free default + your own keys for OpenRouter, Anthropic, OpenAI, Gemini, etc. — optional).

---

## 🧠 Brain Files

Auto-loaded as instruction context into every OpenCode session:

| File | Purpose |
|---|---|
| `AGENTS.md` | Core identity, authorization, `[FOUND-CRITICAL]` output format |
| `OC.md` | Session boot — auto-checks target, tool health, resumes last hunt |
| `CLAUDE.md` | Claude Code project context with quick bash hunt commands |
| `CLAUDE1.md` | Platform notes — H1 CVSS rules, Bugcrowd VRT, Intigriti limits |
| `MASTER_PROMPT.md` | Full 5-phase parallel attack: recon→enum→attack→chain→report |

---

## 🎨 ROXX ABYSS Theme — `themes/roxx.json`

Full 50-token OpenCode v1.19 ThemeJson (dark **ABYSS** palette + light **Blood Moon** palette) with crimson neon, ember orange, violet, gold and toxic-green syntax — plus TUI polish in `config/tui.json`: block blinking cursor, scroll acceleration, mouse, auto diff and auto theme. Applied automatically on every `opencode` launch.

| Role | Dark | Light |
|---|---|---|
| Background / panel / element | `#060003` · `#100409` · `#1B0710` | `#FFF7F8` · `#FFEEF1` · `#FFE0E6` |
| Primary (crimson neon) | `#FF2D45` | `#C8102E` |
| Secondary (violet) | `#C084FC` | `#7C3AED` |
| Accent (ember orange) | `#FF7A45` | `#C2410C` |
| Text / muted | `#F6DDE3` · `#B27C8B` | `#2A0610` · `#7A3B4A` |
| Success / warning / error | `#3DE08A` · `#FFB020` · `#FF3B4E` | `#047857` · `#B45309` · `#B91C1C` |
| Borders (subtle → active) | `#360A16` → `#5A1526` → `#FF2D45` | `#F3D3D9` → `#E7B7C0` → `#C8102E` |
| Syntax | keyword `#FF385C` · function `#FF8A5B` · string `#FFD166` · number `#FF6BD6` · type `#C084FC` | keyword `#C8102E` · function `#C2410C` · string `#9A6700` · number `#A21CAF` · type `#7C3AED` |
| Markdown | heading `#FF4D63` · link `#FF7A45` · code `#FFD166` | heading `#B0102A` · link `#C2410C` · code `#9A6700` |
| Diff | added `#3DE08A` · removed `#FF4D5E` | added `#047857` · removed `#B91C1C` |

---

## 🛠 Scripts

### `roxx-starter` / `roxx-heal` — Starter UI loop

```bash
roxx-starter   # direct menu
roxx-heal      # repair pass, then exit
```

Menu is looped inside the healer script only when explicitly requested (`roxx-starter` / `--ui`); `q` exits. `--no-ui` / `--lite` force repairs-only mode.

### `roxx-start` — plain OpenCode launcher

```bash
roxx-start    # opens/attaches tmux session `roxx` running plain OpenCode
```

No gateway, no proxy — just OpenCode in tmux (falls back to `opencode` directly if tmux isn't installed). The `opencode` wrapper's managed-service preflight prevents the `Managed service port 49374 ... already in use` startup error by moving to a free port when another/stale OpenCode service holds the default port.

### `roxx-prereq` — prerequisites command

```bash
roxx-prereq    # same as: bash ~/.roxx-slave/prereq.sh
```

Installs/repairs all system prerequisites: apt packages, Node.js 20 LTS + npm (nvm → NodeSource → distro), Go, pip, PATH.

### `roxx-banner` — Boot animation
14-phase terminal animation on every opencode launch:
matrix rain → boot sequence → tool scan → CVE feed → exploit chain → war cry

```bash
# Test it standalone
bash ~/.roxx-slave/scripts/roxx-banner

# Fast mode (no delays — good for CI/slow terminals)
ROXX_FAST=1 bash ~/.roxx-slave/scripts/roxx-banner
```

### `hunt.sh` — 25-Phase Autonomous Engine
```bash
# Basic
hunt target.com

# With platform + bounty estimate
hunt target.com HackerOne 5000

# Full args
hunt target.com Bugcrowd 2500 target-id-001
```

Phases: subdomain enum → live detection → crawl → JS analysis → XSS → SQLi → SSRF → XXE → auth bypass → IDOR → GraphQL → WebSocket → cloud → S3 → ATO chain → race condition → file upload → deserialization → SSTI → CSP → chain all → report

### `roxx-healer.sh` — Mega Auto-Healer
Fixes 14 failure classes automatically with no user input:
```bash
roxx-heal
# Fixes: DNS, SSL, PATH, broken apt/npm/go, opencode binary, 
#        node version, python, cron, shell RC, WSL-specific issues
```

---

## 🎯 Skills — 100,000 real `SKILL.md` skills (ROXX Arsenal)

Every skill is a real Agent Skill folder named after what it is used for:
`~/.roxx-slave/arsenal/skills/<skill-name>/SKILL.md` with YAML `name` + `description`,
an evidence-first hunt checklist and the **Titanium Protocol** block.

| Category | Count | What it's for |
|---|--:|---|
| `cve` | 98,734 | Full CVE hunt briefs from the 453,800-CVE vault (all high-signal CVEs) — `cve-2021-44228` |
| `cwe` | 957 | Weakness skills — detection, exploitation, chaining — `cwe-79-...` |
| `wstg` | 122 | OWASP WSTG test skills — `wstg-sess-01-...` |
| `owasp-*` | 40 | Top 10 2021, API Top 10 2023, LLM Top 10, Mobile Top 10 |
| `payload` | 36 | Payload playbooks (XSS, SQLi, SSTI, SSRF, Log4Shell, …) |
| `stack` | 63 | Tech playbooks — `stack-wordpress`, `stack-aws`, `stack-angular`, … |
| `workflow` | 46 | Autonomous hunt workflows — `workflow-recon-passive`, … |
| `agent` | 2 | `titanium-hunt-protocol` + `roxx-arsenal-navigator` |

```bash
roxx-arsenal stats                      # 100,000 skills
roxx-arsenal search wordpress sqli      # find matching SKILL.md skills
roxx-arsenal show titanium-hunt-protocol
roxx-arsenal show stack-wordpress
roxx-arsenal activate titanium-hunt-protocol   # auto-load into OpenCode skills
roxx-evolve                             # learn new CISA KEV + NVD CVEs as new SKILL.md skills
roxx-cve search apache                  # all CVEs offline (vault optional: see roxx-windows-console repo)
```

### ⚡ Titanium Protocol — any model hunts like the strongest
`~/.roxx-slave/brain/TITANIUM_PROTOCOL.md` is auto-loaded into every OpenCode session (config
`instructions` + `system` prompt + the `titanium-hunt-protocol` skill). It is model-agnostic:
OBSERVE → HYPOTHESIZE → PROBE → VERIFY → CHAIN → ADAPT → REPORT, with verification gates,
self-critique, retry budgets and no-hallucination rules — so DeepSeek, Llama, Qwen, Gemini,
GPT, Claude or a local Ollama model all operate like an elite frontier hunter, on any provider/key.

### `target-code-automation`
Invoke in any OpenCode session with `/target-code-automation /path/to/target`:

- **Ingests** entire codebase — no files skipped (hidden, vendor, .git, node_modules)
- **Maps** full call graph + data-flow: every source → sink path
- **Flags** anomalies humans miss: dead endpoints, hardcoded creds, deserialization, race-prone ops, feature-flag auth bypasses
- **Generates** fuzzers, tracers, payload encoders *in the target's own language*
- **Self-modifies** — escalates probes based on every response received

---

## ⚡ After Install

```bash
# Reload shell
source ~/.bashrc

# Launch OpenCode in tmux session `roxx` (plain OpenCode — banner + ROXX theme)
roxx-start

# Launch OpenCode directly (shows ROXX banner, loads brain, sets theme)
opencode

# Re-run prerequisites anytime
roxx-prereq

# Hunt a target
hunt target.com

# Query the 100,000-skill arsenal / learn new CVEs
roxx-arsenal search wordpress
roxx-arsenal show titanium-hunt-protocol
roxx-evolve

# Fix broken tools
roxx-heal

# Test banner standalone
roxx-banner
```

---

## 🔄 Auto-Update on Every New GitHub Release

`install.sh` includes a built-in GitHub release & commit auto-updater (no separate updater script needed):

- **Automatic background updates:** Installed as a 6-hour cron job + `systemd` timer (`roxx-autoupdate.timer`, runs on boot + every 6h) executing `bash ~/.roxx-slave/repo/install.sh --autoupdate`.
- **Self-updating installer:** Running `bash install.sh` checks GitHub `releases/latest` first and re-execs the newest version automatically.
- **Preserves your work:** Keeps `~/findings/`, provider keys in `~/.roxx-slave/providers.env`, and your `~/.config/opencode` state untouched across updates.

```bash
# Check if a new release or commit is available
bash install.sh --check-update

# Update immediately (or use the installed command from anywhere)
roxx-update
# same as:
bash install.sh --autoupdate

# Skip installing the background timer/cron
bash install.sh --no-autoupdate
```

---

<div align="center">

**Operator:** ROXX (Mihir Shishulkar) · HackerOne · Bugcrowd · Intigriti · Synack

*Born in the abyss. Gets deadlier every session. ☠*

</div>

---

## 🖥 Two tools, one engine

| Tool | Where | What |
|---|---|---|
| **ROXX-Slave-Console.exe** | Windows desktop | Native WPF operator console — installs WSL2/Kali, provisions the engine, deploys the 100,000-skill arsenal |
| **`roxx-agent`** | Kali WSL terminal | Self-built full-screen agent console (curses TUI) — blood-red ROXX UI, same pages & flows, backed invisibly by the OpenCode engine |

### `roxx-agent` — Kali WSL terminal console

Launched with `roxx-agent` (no OpenCode branding in the UI; the engine runs headless behind `run -m <provider/model> --auto`).

- **[1] Dashboard** — operator, engine, arsenal stats, CVE vault, toolchain, live hunt status
- **[2] AI Engine** — 14 providers (ROXX Free default — OpenCode-managed free models, no key; OpenRouter, Anthropic, OpenAI, Gemini, Groq, DeepSeek, Mistral, xAI, Together, Fireworks, Cerebras, Ollama, custom) — edit key/model/base and set active model; writes `providers.env` (chmod 600) + `active-engine.json`
- **[3] Arsenal** — search 100,000 real `SKILL.md` skills, preview, `a` activate (symlink into `~/.config/opencode/skills/`), `h` hunt with that skill
- **[4] Hunt** — enter a target/scope; builds the Titanium Protocol prompt and streams the engine hunt live (`n` new hunt · `x` stop · scroll)
- **[5] Account** — create/edit local operator profile (injected into hunt prompts)
- **[6] Logs** — full live agent + hunt log
- **Live console dock** — streaming output pinned to the bottom; `1-6` switch pages, `q` quit

```bash
roxx-agent
```

---

## 📌 Project status — 92% complete (v1.0.4)

- ✅ Windows Operator Console v1.0.4 · Kali WSL `roxx-agent` TUI · 100,000 real `SKILL.md` skills · 453,800-CVE vault · `roxx-evolve` · Titanium any-model protocol · plain OpenCode setup (no gateway) · `prereq.sh` + auto-error-solving installer.
- 🔄 Last 8%: test matrix, CI, more payload playbooks, docs polish.
- 🤝 **Collaborators wanted** — open an issue/PR or reach out on LinkedIn.

