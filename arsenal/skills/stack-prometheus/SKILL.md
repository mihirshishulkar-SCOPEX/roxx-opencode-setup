---
name: stack-prometheus
description: "Prometheus — Testing Playbook — fingerprinting, attack surface, known vulnerability classes, endpoints, test commands and chaining for this technology."
---

# Prometheus — Security Testing Playbook

**ID:** STACK-prometheus  ·  **Category:** stack  ·  **Tags:** stack, prometheus, monitoring

**Category:** Monitoring

## Fingerprint

Prometheus, /graph, /api/v1/status

## High-value paths

- `/graph`
- `/api/v1/query?query=up`
- `/api/v1/targets`
- `/api/v1/status/config`
- `/metrics`
- `/-/healthy`

## Vulnerability focus

- Unauthenticated /api/v1/query
- Exposed config & secrets in targets
- SSRF via /api/v1/query_exemplars? (old)
- Alertmanager webhook abuse
- Exporter endpoints leak

## Tooling

- curl
- nuclei -t prometheus

## Generic checks

- [ ] Confirm the version/fingerprint and map it to known CVEs (nuclei, searchsploit, vendor advisories).
- [ ] Test authentication/authorization on every discovered endpoint (two accounts, different roles).
- [ ] Check exposed configs, backups, debug endpoints and default credentials.
- [ ] Validate any candidate with a minimal reproducible PoC before reporting.

## Reporting cue

Describe the affected component, version evidence, exact request/response, and the concrete impact for a Prometheus deployment.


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
