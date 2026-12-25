---
name: workflow-cloud-azure
description: "Azure Testing Workflow — autonomous hunt workflow: phases, tool commands, decision points, evidence output and escalation paths."
---

# Azure Testing Workflow

**ID:** FLOW-cloud-azure  ·  **Category:** workflow  ·  **Tags:** workflow, cloud, azure

Audit Azure-hosted assets and managed identity paths.

## Playbook

1. Blob containers: *.blob.core.windows.net enumeration & SAS leaks
2. App Services: *.azurewebsites.net, default auth, deployment slots
3. SSRF to instance metadata with Metadata: true header
4. Subdomain takeover (*.cloudapp.azure.com, trafficmanager)
5. Storage keys, Function keys, App Insights keys in code
6. Managed identity token acquisition via SSRF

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
