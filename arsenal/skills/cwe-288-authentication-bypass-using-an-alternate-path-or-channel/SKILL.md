---
name: cwe-288-authentication-bypass-using-an-alternate-path-or-channel
description: "CWE-288 — Authentication Bypass Using an Alternate Path or Channel. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-288 — Authentication Bypass Using an Alternate Path or Channel

**ID:** CWE-288  ·  **Category:** cwe  ·  **Tags:** cwe, base, authentication, bypass, alternate, path, channel

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product requires authentication, but the product has an alternate path or channel that does not require authentication.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.
- **PHASE** Architecture and Design · **NOTE** This is often seen in web applications that assume that access to a particular CGI program can only be obtained through a front screen, when the supporting programs are directly accessible. But this problem is not just in web apps.

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** This weakness can be detected using tools and techniques that require manual (human) analysis, such as penetration testing, threat modeling, and interactive tools that allow the tester to record and modify an active session. Specifically, manual analysis can be useful for finding this weakness, and for minimizing false positives assuming an understanding of business logic. However, it might not achieve desired code coverage within limited time constraints. For black-box analysis, if credentials are not known for privileged accounts, then the most security-critical portions of the application may not receive sufficient attention. · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism

### Observed examples

- **REFERENCE** CVE-2025-68708 · **DESCRIPTION** Android-based application uses a GUI overlay to restrict access instead of the authentication API, allowing bypass of PIN lock. · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-68708
- **REFERENCE** CVE-2026-86084 · **DESCRIPTION** Disabling a feature does not prevent access to endpoints, enabling an alternate route to login · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-86084
- **REFERENCE** CVE-2000-1179 · **DESCRIPTION** Router allows remote attackers to read system logs without authentication by directly connecting to the login screen and typing certain control characters. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-1179
- **REFERENCE** CVE-1999-1454 · **DESCRIPTION** Attackers with physical access to the machine may bypass the password prompt by pressing the ESC (Escape) key. · **LINK** https://www.cve.org/CVERecord

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Funnel all access through a single choke point to simplify how users can access a resource. For every access, perform a check to determine if the user has permissions to access the resource.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:306:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:284:VIEW ID:1340:ORDINAL:Primary NATURE:PeerOf:CWE ID:420:VIEW ID:1000

**Related attack patterns (CAPEC):** 127 665

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Authentication Bypass by Alternate Path/Channel
- **TAXONOMY NAME** OWASP Top Ten 2007 · **ENTRY ID** A10 · **ENTRY NAME** Failure to Restrict URL Access · **MAPPING FIT** CWE More Specific

## Notes

::TYPE:Relationship:NOTE:overlaps Unprotected Alternate Channel::TYPE:Maintenance:NOTE:This CWE entry is relatively incomplete and might be frequently misused during mapping. It needs closer investigation due to its inclusion in the 2026 Top 25.::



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
