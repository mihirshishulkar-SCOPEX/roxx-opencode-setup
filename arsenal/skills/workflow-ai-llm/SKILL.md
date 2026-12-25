---
name: workflow-ai-llm
description: "LLM Application Testing Workflow — autonomous hunt workflow: phases, tool commands, decision points, evidence output and escalation paths."
---

# LLM Application Testing Workflow

**ID:** FLOW-ai-llm  ·  **Category:** workflow  ·  **Tags:** workflow, ai, llm

Test LLM apps for prompt injection, data leaks, and tool abuse.

## Playbook

1. Map inputs/outputs and tools/plugins the model can access
2. Direct prompt injection: instruction override, system prompt extraction
3. Indirect injection: uploaded docs, URLs, RAG chunks, tool results
4. Tool/function-call abuse: SSRF, file access, state changes
5. Data isolation: cross-user/cross-tenant prompt & RAG leakage
6. Output handling: XSS/SQLi/SSRF via model output; moderation bypass
7. DoS: token amplification, infinite tool loops, quota abuse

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
