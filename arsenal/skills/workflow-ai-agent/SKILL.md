---
name: workflow-ai-agent
description: "AI Agent & MCP Security Workflow — autonomous hunt workflow: phases, tool commands, decision points, evidence output and escalation paths."
---

# AI Agent & MCP Security Workflow

**ID:** FLOW-ai-agent  ·  **Category:** workflow  ·  **Tags:** workflow, ai, agent, mcp

Test autonomous agents and tool-using systems.

## Playbook

1. Enumerate tools/permissions the agent has; test scope limits
2. Prompt injection → tool misuse (send email, read files, call APIs)
3. Confused deputy: agent trusts untrusted content
4. Sandbox escape: shell tool, file system, network access
5. MCP server security: auth, SSRF, path traversal, prompt poisoning
6. Action approval bypass & logging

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
