---
name: cwe-436-interpretation-conflict
description: "CWE-436 — Interpretation Conflict. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-436 — Interpretation Conflict

**ID:** CWE-436  ·  **Category:** cwe  ·  **Tags:** cwe, class, interpretation, conflict

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

Product A handles inputs or steps differently than Product B, which causes A to perform incorrect actions based on its perception of B's state.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design Implementation · **NOTE** This is generally found in proxies, firewalls, anti-virus software, and other intermediary devices that monitor, allow, deny, or modify traffic based on how the client or server is expected to behave.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Other · **IMPACT** Unexpected State · **IMPACT** Varies by Context

### Observed examples

- **REFERENCE** CVE-2005-1215 · **DESCRIPTION** Bypass filters or poison web cache using requests with multiple Content-Length headers, a non-standard behavior. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1215
- **REFERENCE** CVE-2002-0485 · **DESCRIPTION** Anti-virus product allows bypass via Content-Type and Content-Disposition headers that are mixed case, which are still processed by some clients. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0485
- **REFERENCE** CVE-2002-1978 · **DESCRIPTION** FTP clients sending a command with PASV in the argument can cause firewalls to misinterpret the server's error as a valid response, allowing filter bypass. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1978
- **REFERENCE** CVE-2002-1979 · **DESCRIPTION** FTP clients sending a command with PASV in the argument can cause firewalls to misinterpret the server's error as a val

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:435:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 105 273 34

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Multiple Interpretation Error (MIE)
- **TAXONOMY NAME** WASC · **ENTRY ID** 27 · **ENTRY NAME** HTTP Response Smuggling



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
