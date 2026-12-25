---
name: roxx-arsenal-navigator
description: "How any model finds and uses the 10,000+ skill library (real SKILL.md files under ~/.roxx-slave/arsenal/skills/<name>/SKILL.md). Use at the start of every hunt to load the right stack, workflow, CWE, OWASP, payload, WSTG and CVE skill files and activate them for OpenCode."
---

# ROXX ARSENAL NAVIGATOR — 10,000+ real SKILL.md files

The arsenal lives at `~/.roxx-slave/arsenal/`:
- `manifest.json` — every skill (id, name, title, category, tags, summary, file)
- `skills/<name>/SKILL.md` — one real Agent Skill per folder (YAML `name` + `description`)
- categories: `stack`, `workflow`, `cwe`, `owasp`, `payload`, `wstg`, `cve`, `agent`

## Find the right skills
```bash
roxx-arsenal stats                      # totals per category
roxx-arsenal list stack                 # browse a category
roxx-arsenal search wordpress rce       # full-text search title/tags/summary
roxx-arsenal show stack-wordpress       # print the full SKILL.md
roxx-arsenal random                     # serendipity
roxx-arsenal activate stack-wordpress   # symlink into ~/.config/opencode/skills/
roxx-cve search apache                  # search 453,800 CVEs
roxx-evolve --stats                     # auto-learned CVEs added to arsenal
```

## Workflow
1. `roxx-arsenal search <tech>` → open the stack skill.
2. `roxx-arsenal search <surface>` → open the matching workflow/payload/CWE/WSTG skill.
3. `roxx-cve search <product>` → open relevant CVE briefs.
4. Follow the **Titanium Protocol** (`roxx-arsenal show titanium-hunt-protocol`) on every task.
5. `roxx-arsenal activate <name>` for any skill you want OpenCode to auto-load this session.
