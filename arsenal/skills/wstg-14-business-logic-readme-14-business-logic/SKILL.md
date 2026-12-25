---
name: wstg-14-business-logic-readme-14-business-logic
description: "OWASP WSTG test WSTG-14-BUSINESS-LOGIC-README — 14 Business Logic. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-14-BUSINESS-LOGIC-README — 14 Business Logic

**ID:** WSTG-14-BUSINESS-LOGIC-README  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, business, logic

> OWASP Web Security Testing Guide (v4.2) · category: Business_Logic

14.0 [Introduction to Business Logic](00-Introduction_to_Business_Logic.md)

14.1 [Business Logic Data Validation](01-Business_Logic_Data_Validation.md)

14.2 [Ability to Forge Requests](02-Ability_to_Forge_Requests.md)

14.3 [Integrity Checks](03-Integrity_Checks.md)

14.4 [Process Timing](04-Process_Timing.md)

14.5 [Number of Times a Function Can Be Used Limits](05-Number_of_Times_a_Function_Can_Be_Used_Limits.md)

14.6 [Circumvention of Work Flows](06-Circumvention_of_Work_Flows.md)

14.7 [Defenses Against Application Misuse](07-Defenses_Against_Application_Misuse.md)

14.8 [Upload of Unexpected File Types](08-Upload_of_Unexpected_File_Types.md)

14.9 [Upload of Malicious Files](09-Upload_of_Malicious_Files.md)

14.10 [Payment Functionality](10-Payment_Functionality.md)

14.11 [Denial of Inventory](11-Denial_of_Inventory.md)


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
