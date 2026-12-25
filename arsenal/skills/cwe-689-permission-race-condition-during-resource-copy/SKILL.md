---
name: cwe-689-permission-race-condition-during-resource-copy
description: "CWE-689 — Permission Race Condition During Resource Copy. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-689 — Permission Race Condition During Resource Copy

**ID:** CWE-689  ·  **Category:** cwe  ·  **Tags:** cwe, compound, permission, race, condition, during, resource, copy

**Abstraction:** Compound · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product, while copying or cloning a resource, does not set the resource's permissions or access control until the copy is complete, leaving the resource exposed to other spheres while the copy is taking place.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Perl · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** Common examples occur in file archive extraction, in which the product begins the extraction with insecure default permissions, then only sets the final permissions (as specified in the archive) once the copy is complete. The larger the archive, the larger the timing window for the race condition. This weakness has also occurred in some operating system utilities that perform copies of deeply nested directories containing a large number of files. This weakness can occur in any type of functionality that involves copying objects or resources in a multi-user environment, including at the application level. For example, a document management system might allow a user to copy a private document, but if it does not set the new copy to be private as soon as the copy begins, then other users might be able to view the document while the copy is still taking 

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Application Data · **IMPACT** Modify Application Data

### Observed examples

- **REFERENCE** CVE-2002-0760 · **DESCRIPTION** Archive extractor decompresses files with world-readable permissions, then later sets permissions to what the archive specified. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0760
- **REFERENCE** CVE-2005-2174 · **DESCRIPTION** Product inserts a new object into database before setting the object's permissions, introducing a race condition. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2174
- **REFERENCE** CVE-2006-5214 · **DESCRIPTION** Error file has weak permissions before a chmod is performed. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-5214
- **REFERENCE** CVE-2005-2475 · **DESCRIPTION** Archive permissions issue using hard link. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-2475
- **REFERENCE** CVE-2003-0265 · **DESCRIPTION** Database product creates files world-writable before initializing the setuid bits

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:362:VIEW ID:1000:ORDINAL:Primary NATURE:Requires:CWE ID:362:VIEW ID:1000 NATURE:Requires:CWE ID:732:VIEW ID:1000

**Related attack patterns (CAPEC):** 26 27

## Notes

::TYPE:Research Gap:NOTE:Under-studied. It seems likely that this weakness could occur in any situation in which a complex or large copy operation occurs, when the resource can be made available to other spheres as soon as it is created, but before its initialization is complete.::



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
