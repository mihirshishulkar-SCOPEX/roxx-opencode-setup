# SESSION STATE — 2026-12-28 (current)

**Repo:** `mihirshishulkar-SCOPEX/roxx-opencode-setup`

## Current architecture — plain OpenCode, no gateway

- **No gateway / proxy / API key.** `config/opencode.jsonc` is a normal OpenCode config:
  `"model": "opencode/deepseek-v4.1-flash-free"`, `"small_model": "opencode/hy4-flash-free"`.
  OpenCode handles free-model auth itself.
- **Prerequisites are a separate command:** `bash prereq.sh` installs apt packages
  (git curl wget ca-certificates tmux python3 python3-pip python3-venv build-essential jq unzip zip xz-utils
  gnupg lsb-release golang-go nmap sqlmap dnsutils iproute2), Node.js 20 LTS + npm
  (existing → nvm → NodeSource → distro), Go and pip; self-fixes apt locks, dpkg state and DNS.
  Installed after setup as `roxx-prereq` / `~/.roxx-slave/prereq.sh`.
- **Real install with auto error solving:** `bash install.sh`
  - `retry` backoff for network/apt/npm/opencode operations
  - apt/dpkg lock + broken-state repair, DNS self-heal
  - npm cache clean + plugin reinstall when `node_modules` incomplete
  - invalid/missing `opencode.jsonc` restored automatically
  - **AUTO-HEAL** pass before verification re-installs missing node/opencode, re-copies agent/arsenal, runs `roxx-healer.sh --no-ui`, re-verifies
  - `ERR` trap logs to `~/.roxx-slave/install-errors.log`, clears locks/DNS, runs healer, tells user to resume with `--no-nuke`
  - interactive gate: missing prerequisites → tells user to run `bash prereq.sh` (non-interactive auto-runs `prereq.sh --yes`)
- **Starter UI loop inside `scripts/roxx-healer.sh`** (`roxx-heal` = repair + menu, `roxx-starter` = menu only, `--ui` / `--no-ui`).
- **`roxx-start`** = plain OpenCode launcher in tmux session `roxx` (no gateway, no wrapper stack).
- **Old-script cleanup:** installer wipes old `roxx-*` from `scripts/`, `~/.local/bin`, `/usr/local/bin`, legacy gateway remnants, strips + re-appends aliases.
- **Agent (`agent/roxx-agent.py`):** default ROXX Free (OpenCode-managed free models, no key) + optional providers; legacy gateway provider removed.
- **Arsenal:** 100,000 real `SKILL.md` skills (v5.0.0, 98,734 CVE briefs) in `arsenal/`.

## Quick start

```bash
git clone https://github.com/mihirshishulkar-SCOPEX/roxx-opencode-setup
cd roxx-opencode-setup
bash prereq.sh     # separate prerequisites command (run it yourself)
bash install.sh    # plain OpenCode + self-healing install
roxx-start         # open OpenCode in tmux
```
