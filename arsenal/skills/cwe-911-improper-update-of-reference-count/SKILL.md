---
name: cwe-911-improper-update-of-reference-count
description: "CWE-911 — Improper Update of Reference Count. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-911 — Improper Update of Reference Count

**ID:** CWE-911  ·  **Category:** cwe  ·  **Tags:** cwe, base, update, reference, count

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses a reference count to manage a resource, but it does not update or incorrectly updates the reference count.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Sometimes
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Sometimes
- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Background**

- Reference counts can be used when tracking how many objects contain a reference to a particular resource, such as in memory management or garbage collection. When the reference count reaches zero, the resource can be de-allocated or reused because there are no more objects that use it.

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Resource Consumption (Other) · **LIKELIHOOD** High · **NOTE** If an adversary can prevent a reference count from reaching zero, then resources might not be released when they are supposed to, thus causing resources to become scarce for future needs.
- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **LIKELIHOOD** Low · **NOTE** If an adversary can cause a reference count to reach zero when the resource is still in use, then a resource might be released before it is supposed to be, possibly forcing an error that causes the product to crash or exit out of its current operation.

### Observed examples

- **REFERENCE** CVE-2002-0574 · **DESCRIPTION** Chain: reference count is not decremented, leading to memory leak in OS by sending ICMP packets. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0574
- **REFERENCE** CVE-2004-0114 · **DESCRIPTION** Reference count for shared memory not decremented when a function fails, potentially allowing unprivileged users to read kernel memory. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0114
- **REFERENCE** CVE-2006-3741 · **DESCRIPTION** Chain: improper reference count tracking leads to file descriptor consumption · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-3741
- **REFERENCE** CVE-2007-1383 · **DESCRIPTION** Chain: integer overflow in reference counter causes the same variable to be destroyed twice. · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-1383
- **REFERENCE** CVE-2007-1700 · **DESCRIPTION** Incorrect reference coun

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:664:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:672:VIEW ID:1000 NATURE:CanPrecede:CWE ID:772:VIEW ID:1000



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
