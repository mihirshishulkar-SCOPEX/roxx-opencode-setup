---
name: owasp-llm-top10-llm08-llm08-2025-vector-and-embedding-weaknesses
description: "LLM08:2025 — Vector and Embedding Weaknesses (LLM-TOP10-LLM08). Use when assessing this OWASP risk area: testing methodology, attack vectors, common mistakes and chaining to maximum impact."
---

# LLM08:2025 — Vector and Embedding Weaknesses

**ID:** LLM-TOP10-LLM08  ·  **Category:** owasp-llm-top10  ·  **Tags:** owasp, ai, rag, embeddings

**Framework:** OWASP Top 10 for LLM Applications

## What it is

Weaknesses in RAG and embedding systems can lead to data leakage, poisoning, or cross-tenant access.

## Testing checklist

- [ ] Test tenant isolation in vector stores.
- [ ] Try embedding inversion and document poisoning.
- [ ] Check access control on retrieved chunks.

## Evidence to capture

- Request/response pair or screenshot proving the behavior (redact PII).
- The exact role/account used and the role/resource that should have been denied.
- One-line statement of business impact (data, money, control).

## Remediation

- Enforce the control server-side on every request and every object.
- Add regression tests and monitoring; map to OWASP ASVS controls.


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
