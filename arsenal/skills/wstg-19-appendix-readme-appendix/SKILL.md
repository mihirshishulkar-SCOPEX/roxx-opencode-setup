---
name: wstg-19-appendix-readme-appendix
description: "OWASP WSTG test WSTG-19-APPENDIX-README — Appendix. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-19-APPENDIX-README — Appendix

**ID:** WSTG-19-APPENDIX-README  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, appendix

> OWASP Web Security Testing Guide (v4.2) · category: Appendix

Appendix A. [History](A-History.md)

Appendix B. [Testing Tools Resource](B-Testing_Tools_Resource.md)

Appendix C. [Suggested Reading](C-Suggested_Reading.md)

Appendix D. [Fuzzing](D-Fuzzing.md)

Appendix E. [Encoded Injection](E-Encoded_Injection.md)

Appendix F. [Leveraging Dev Tools](F-Leveraging_Dev_Tools.md)

Appendix G. [Penetration Testing Methodologies](G-Penetration_Testing_Methodologies.md)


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
