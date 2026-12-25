---
name: stack-django
description: "Django — Testing Playbook — fingerprinting, attack surface, known vulnerability classes, endpoints, test commands and chaining for this technology."
---

# Django — Security Testing Playbook

**ID:** STACK-django  ·  **Category:** stack  ·  **Tags:** stack, django, python-framework

**Category:** Python Framework

## Fingerprint

X-Frame-Options: DENY, csrftoken, django admin at /admin

## High-value paths

- `/admin/`
- `/api/`
- `/api/docs/`
- `/api/schema/`
- `/django-admin/`
- `/__debug__/`
- `/static/admin/`
- `/media/`

## Vulnerability focus

- DEBUG=True error pages & settings leakage
- SECRET_KEY exposure → signed cookie forging
- Django admin weak creds / missing rate limit
- DRF permission class mistakes (IDOR/BOLA)
- Allowed hosts / host header injection
- SQLi via raw() / extra() / cursor

## Tooling

- django-check
- nuclei -t django
- Burp

## Generic checks

- [ ] Confirm the version/fingerprint and map it to known CVEs (nuclei, searchsploit, vendor advisories).
- [ ] Test authentication/authorization on every discovered endpoint (two accounts, different roles).
- [ ] Check exposed configs, backups, debug endpoints and default credentials.
- [ ] Validate any candidate with a minimal reproducible PoC before reporting.

## Reporting cue

Describe the affected component, version evidence, exact request/response, and the concrete impact for a Django deployment.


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
