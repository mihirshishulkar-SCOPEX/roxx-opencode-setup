---
name: payload-secrets-leak
description: "Secret & Source Leakage Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Secret & Source Leakage Playbook and verifying injection points."
---

# Secret & Source Leakage Playbook

**ID:** PAYLOAD-secrets-leak  ·  **Category:** payload  ·  **Tags:** payload, secrets, osint, recon

**Tags:** secrets, osint, recon

**Places to look**
- JS bundles + source maps (`*.js.map`), webpack chunks, runtime configs, inline scripts.
- `.git/` (HEAD, config, index), `.env`, `.svn`, backups (`.bak`, `.old`, `.zip`, `~`).
- npm/package registries, Docker Hub image layers, GitHub public repos and gists, CI logs.
- Postman publics, Swagger/OpenAPI, Firebase config, Android/iOS binaries (apk/ipa, strings).
- Error messages, stack traces, analytics IDs, public task trackers/README.

**Dorks**
- GitHub: `org:target "api_key"`, `"Authorization: Bearer"`, `filename:.env`, `password`, `secret`, `token`.
- Google: `site:target.com ext:json`, `inurl:env`, `site:pastebin.com target`.
- Sourcegraph/grep.app search; trufflehog/gitleaks; nuclei exposed-secrets templates.

**Validation:** confirm the credential is live with a *read-only, minimal* API call; do not exfiltrate data. Report scope & remediation (revoke/rotate).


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
