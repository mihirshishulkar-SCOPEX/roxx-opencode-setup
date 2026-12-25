---
name: cwe-219-storage-of-file-with-sensitive-data-under-web-root
description: "CWE-219 — Storage of File with Sensitive Data Under Web Root. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-219 — Storage of File with Sensitive Data Under Web Root

**ID:** CWE-219  ·  **Category:** cwe  ·  **Tags:** cwe, variant, storage, file, sensitive, data, under, root

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product stores sensitive data under the web document root with insufficient access control, which might make it accessible to untrusted parties.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Web Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Operation Implementation · **NOTE** Besides public-facing web pages and code, products may store sensitive data, code that is not directly invoked, or other files under the web document root of the web server, assuming the data cannot be accessed because there are no links to it.
- **PHASE** Operation Implementation · **NOTE** COMMISSION: This weakness refers to an incorrect design related to an architectural security tactic.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** If the server is not configured or otherwise used to prevent direct access to those files, then attackers may obtain this sensitive data.

### Observed examples

- **REFERENCE** CVE-2005-1835 · **DESCRIPTION** Data file under web root. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1835
- **REFERENCE** CVE-2005-2217 · **DESCRIPTION** Data file under web root. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2217
- **REFERENCE** CVE-2002-1449 · **DESCRIPTION** Username/password in data file under web root. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1449
- **REFERENCE** CVE-2002-0943 · **DESCRIPTION** Database file under web root. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0943
- **REFERENCE** CVE-2005-1645 · **DESCRIPTION** database file under web root. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1645

## Remediation

- **PHASE** Implementation System Configuration · **DESCRIPTION** Avoid storing information under the web root directory.
- **PHASE** System Configuration · **DESCRIPTION** Access control permissions should be set to prevent reading/writing of sensitive files inside/outside of the web directory.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:552:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Sensitive Data Under Web Root
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A10 · **ENTRY NAME** Insecure Configuration Management · **MAPPING FIT** CWE More Specific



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
