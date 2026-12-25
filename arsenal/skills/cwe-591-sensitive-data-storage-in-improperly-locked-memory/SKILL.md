---
name: cwe-591-sensitive-data-storage-in-improperly-locked-memory
description: "CWE-591 — Sensitive Data Storage in Improperly Locked Memory. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-591 — Sensitive Data Storage in Improperly Locked Memory

**ID:** CWE-591  ·  **Category:** cwe  ·  **Tags:** cwe, variant, sensitive, data, storage, improperly, locked, memory

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product stores sensitive data in memory that is not locked, or that has been incorrectly locked.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Background**

- On Windows systems, the VirtualLock function can lock a page of memory to ensure that it will remain present in memory and not be swapped to disk. However, on older versions of Windows, such as 95, 98, or Me, the VirtualLock() function is only a stub and provides no protection. On POSIX systems, the mlock() call ensures that a page will stay resident in memory but does not guarantee that the page will not appear in the swap. Some platforms, in particular Linux, do make the guarantee that the page will not be swapped, but this is non-standard and is not portable. Calls to mlock() also require supervisor privilege.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** The developer might use functions such as VirtualLock() or mlock(). On some systems, this does not guarantee that the page will not appear in the swap. See Background Details.

**Affected resources**

- Memory

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **IMPACT** Read Memory · **NOTE** The memory, including sensitive data, might be written to swap files on disk by the virtual memory manager, possibly making the data more accessible to adversaries.

### Observed examples

- **REFERENCE** CVE-2024-38106 · **DESCRIPTION** OS kernel stores sensitive data in improperly locked memory, allowing local users to gain privileges by winning a race condition · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-38106

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Identify data that needs to be protected from swapping and choose platform-appropriate protection mechanisms.
- **PHASE** Implementation · **DESCRIPTION** When using potentially risky functions such as mlock() or VirtualLock(), check return values to ensure that locking operations are successful.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:413:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A8 · **ENTRY NAME** Insecure Storage · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM06-C · **ENTRY NAME** Ensure that sensitive data is not written out to disk
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP23 · **ENTRY NAME** Exposed Data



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
