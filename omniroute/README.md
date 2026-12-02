# ROXX OmniRoute Setup ☠

Unified AI gateway routing **OpenCode**, **Claude CLI**, **Codex**, **Aider**, and **Gemini/Mistral/Cohere** clients through OmniRoute on `:20128`.

## Included Files

```
omniroute/
├── setup-omniroute.sh              ← Standalone or called by root install.sh
├── roxx-start                      ← Tmux launcher: boots OmniRoute + Claude CLI + OpenCode + Shell
├── env.template                    ← Server .env template (PORT, host, encryption key)
├── combos-template.json            ← ROXX + gemini smart fallback combo configs (sanitized)
├── model-aliases.json              ← All 26 model aliases (AGY, OpenRouter free, Gemini)
├── settings-template.json          ← Chaos mode, thinking budget, provider strategies
├── claude-omniroute-settings.json  ← Claude Code settings routed via OmniRoute :20128
└── bridge/
    ├── omniroute-bridge.sh         ← WSL2 → Windows host socat forwarder (:20128)
    └── omniroute-bridge.service    ← Systemd service keeping the WSL2 bridge alive
```

## Install Modes

### Auto (recommended)
Automatically detects if running under WSL2 with OmniRoute hosted on Windows (`bridge` mode) or installs `omniroute` + `pm2` natively (`local` mode):
```bash
bash omniroute/setup-omniroute.sh --key sk-YOUR_OMNIROUTE_KEY
```

### Force Local Server (Linux / macOS / standalone VPS)
Installs `npm install -g omniroute pm2`, generates `~/.omniroute/.env` with a fresh encryption key, and launches `omniroute serve --port 20128 --no-open` under PM2:
```bash
bash omniroute/setup-omniroute.sh --mode local --key sk-YOUR_OMNIROUTE_KEY
```

### Force WSL2 Bridge (Windows hosts OmniRoute, WSL2 clients connect to localhost:20128)
Installs `socat` + `/usr/local/bin/omniroute-bridge.sh` + `systemd` unit `omniroute-bridge.service`:
```bash
bash omniroute/setup-omniroute.sh --mode bridge --key sk-YOUR_OMNIROUTE_KEY
```

## Launch Everything (`roxx-start`)

```bash
roxx-start          # Ensures OmniRoute is up + opens tmux with Claude, OpenCode, Shell
roxx-start status   # Check OmniRoute & tmux session health
roxx-start attach   # Reattach to existing roxx tmux session
roxx-start stop     # Stop OmniRoute + tmux
```

## Combos & Aliases
Import `combos-template.json`, `model-aliases.json`, and `settings-template.json` in the OmniRoute dashboard (`http://localhost:20128`) after connecting your provider accounts.
