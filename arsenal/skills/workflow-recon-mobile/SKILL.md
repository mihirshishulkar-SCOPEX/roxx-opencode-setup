---
name: workflow-recon-mobile
description: "Mobile App Recon (Authorized) — autonomous hunt workflow: phases, tool commands, decision points, evidence output and escalation paths."
---

# Mobile App Recon (Authorized)

**ID:** FLOW-recon-mobile  ·  **Category:** workflow  ·  **Tags:** workflow, recon, mobile

Extract endpoints, secrets and API behavior from authorized mobile apps.

## Playbook

1. APK: apktool, jadx, MobSF; strings; decompile; assets; manifest
2. IPA: unzip, class-dump, strings, Info.plist, entitlements
3. Extract base URLs, API keys, Firebase config, hidden endpoints
4. Proxy lab traffic through Burp/mitmproxy with system CA; bypass pinning with Frida
5. Compare mobile API surface to web for weaker endpoints/versions

## Output

- A short map of what was checked and what remains.
- Candidate findings with request/response evidence.
- Confidence level per finding; only validated items move to the report.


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
