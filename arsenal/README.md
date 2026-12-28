# ROXX Arsenal v3 — real Agent Skills

Every skill is a folder named after the skill it is used for, containing a real `SKILL.md`
with YAML frontmatter (`name`, `description`) and an any-model **Titanium Protocol** block.

```
arsenal/
  manifest.json                 # all skills: id, name, title, category, tags, summary, file
  PROTOCOL.md                   # full Titanium Hunt Protocol
  skills/<skill-name>/SKILL.md  # 100,000 skills
```

Categories: `agent` (protocol + navigator), `cwe`, `wstg`, `owasp-*`, `payload`, `stack`,
`workflow`, `cve` (CVE hunt briefs, 2020–2026).

```bash
roxx-arsenal stats
roxx-arsenal search wordpress sqli
roxx-arsenal show titanium-hunt-protocol
roxx-arsenal activate stack-wordpress   # symlink into ~/.config/opencode/skills/
roxx-evolve                              # learn new CVEs (CISA KEV + NVD) as new SKILL.md files
```
