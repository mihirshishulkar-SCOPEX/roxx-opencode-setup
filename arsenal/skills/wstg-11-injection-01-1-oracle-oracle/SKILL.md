---
name: wstg-11-injection-01-1-oracle-oracle
description: "OWASP WSTG test WSTG-11-INJECTION-01-1-ORACLE — Oracle. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-11-INJECTION-01-1-ORACLE — Oracle

**ID:** WSTG-11-INJECTION-01-1-ORACLE  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, injection

> OWASP Web Security Testing Guide (v4.2) · category: Injection

## Summary

Web-based PL/SQL applications are enabled by the PL/SQL Gateway, which translates web requests into database queries. Many deployments expose this through [Oracle REST Data Services (ORDS)](https://docs.oracle.com/en/database/oracle/oracle-rest-data-services/26.1/orddg/introduction-to-Oracle-REST-Data-Services.html), often fronting [Oracle APEX](https://docs.oracle.com/en/database/oracle/apex/). Older estates may still use Apache `mod_plsql`, Oracle HTTP Server, Oracle Application Server, Portal, HTML DB / APEX predecessors, WebDB, or the XML Database (XDB) web server.

This chapter focuses on recognizing and testing PL/SQL Gateway endpoints, including legacy `mod_plsql` and Application Server deployments that remain in production. Apply the same input-validation mindset to ORDS and APEX surfaces, and use the general [SQL Injection](01-SQL_Injection.md) guidance for Oracle-backed applications that do not expose the gateway.


> (excerpt — see OWASP WSTG for the full chapter)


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
