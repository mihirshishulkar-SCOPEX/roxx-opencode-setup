---
name: workflow-agent-workflow
description: "AI Agent Hunting Loop (Context → Hypothesis → Proof) — autonomous hunt workflow: phases, tool commands, decision points, evidence output and escalation paths."
---

# AI Agent Hunting Loop (Context → Hypothesis → Proof)

**ID:** FLOW-agent-workflow  ·  **Category:** workflow  ·  **Tags:** workflow, ai, agent, workflow

Run a disciplined AI-assisted hunt without hallucinations.

## Playbook

1. Load target scope + skills from the arsenal (grep by tech/vuln class)
2. Recon → map endpoints → generate hypotheses from skill checklists
3. For every hypothesis: verify against live responses before claiming a bug
4. Proof-of-concept minimal, reproducible; record request/response
5. Report only validated findings; note confidence and open questions
6. Update the arsenal with new techniques after every hunt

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
