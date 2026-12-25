---
name: cwe-433-unparsed-raw-web-content-delivery
description: "CWE-433 — Unparsed Raw Web Content Delivery. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-433 — Unparsed Raw Web Content Delivery

**ID:** CWE-433  ·  **Category:** cwe  ·  **Tags:** cwe, variant, unparsed, content, delivery

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product stores raw content or supporting code under the web document root with an extension that is not specifically handled by the server.

### Extended description

If code is stored in a file with an extension such as .inc or .pl, and the web server does not have a handler for that extension, then the server will likely send the contents of the file directly to the requester without the pre-processing that was expected. When that file contains sensitive information such as database credentials, this may allow the attacker to compromise the application or associated components.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation
- **PHASE** Operation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data

### Observed examples

- **REFERENCE** CVE-2002-1886 · **DESCRIPTION** .inc file stored under web document root and returned unparsed by the server · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1886
- **REFERENCE** CVE-2002-2065 · **DESCRIPTION** .inc file stored under web document root and returned unparsed by the server · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-2065
- **REFERENCE** CVE-2005-2029 · **DESCRIPTION** .inc file stored under web document root and returned unparsed by the server · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2029
- **REFERENCE** CVE-2001-0330 · **DESCRIPTION** direct request to .pl file leaves it unparsed · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0330
- **REFERENCE** CVE-2002-0614 · **DESCRIPTION** .inc file · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0614
- **REFERENCE** CVE-2004-2353 · **DESCRIPTION** unparsed config.conf file · **LINK*

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Perform a type check before interpreting files.
- **PHASE** Architecture and Design · **DESCRIPTION** Do not store sensitive information in files which may be misinterpreted.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:219:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Unparsed Raw Web Content Delivery

## Notes

::TYPE:Relationship:NOTE:This overlaps direct requests (CWE-425), alternate path (CWE-424), permissions (CWE-275), and sensitive file under web root (CWE-219).::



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
