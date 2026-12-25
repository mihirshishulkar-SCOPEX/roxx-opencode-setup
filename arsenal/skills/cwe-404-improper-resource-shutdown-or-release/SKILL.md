---
name: cwe-404-improper-resource-shutdown-or-release
description: "CWE-404 — Improper Resource Shutdown or Release. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-404 — Improper Resource Shutdown or Release

**ID:** CWE-404  ·  **Category:** cwe  ·  **Tags:** cwe, class, resource, shutdown, release

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not release or incorrectly releases a resource before it is made available for re-use.

### Extended description

When a resource is created or allocated, the developer is responsible for properly releasing the resource as well as accounting for all potential paths of expiration or invalidation, such as a set period of time or revocation.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Detection methods

- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** This weakness can be detected using dynamic tools and techniques that interact with the software using large test suites with many diverse inputs, such as fuzz testing (fuzzing), robustness testing, and fault injection. The software's operation may slow down, but it should not become unstable, crash, or generate incorrect results. Resource clean up errors might be detected with a stress-test by calling the software simultaneously from a large number of threads or processes, and looking for evidence of any unexpected behavior. The software's operation may slow down, but it should not become unstable, crash, or generate incorrect results. · **EFFECTIVENESS** Moderate
- **METHOD** Manual Dynamic Analysis · **DESCRIPTION** Identify error conditions that are not likely to occur during normal usage and trigger them. For example, run the product under low memory conditions, run with insufficient privileges or permissions, interrupt a transaction before it is completed, or disable connectivity to basic network services such as DNS. Monitor the software for any unexpected behavior. If you trigger an unhandled exception or similar err

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **SCOPE** Other · **IMPACT** DoS: Resource Consumption (Other) · **IMPACT** Varies by Context · **NOTE** Most unreleased resource issues result in general software reliability problems, but if an attacker can intentionally trigger a resource leak, the attacker might be able to launch a denial of service attack by depleting the resource pool.
- **SCOPE** Confidentiality · **IMPACT** Read Application Data · **NOTE** When a resource containing sensitive information is not correctly shutdown, it may expose the sensitive data in a subsequent allocation.

### Observed examples

- **REFERENCE** CVE-1999-1127 · **DESCRIPTION** Does not shut down named pipe connections if malformed data is sent. · **LINK** https://www.cve.org/CVERecord?id=CVE-1999-1127
- **REFERENCE** CVE-2001-0830 · **DESCRIPTION** Sockets not properly closed when attacker repeatedly connects and disconnects from server. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-0830
- **REFERENCE** CVE-2002-1372 · **DESCRIPTION** Chain: Return values of file/socket operations are not checked (CWE-252), allowing resultant consumption of file descriptors (CWE-772). · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1372

## Remediation

- **PHASE** Requirements · **STRATEGY** Language Selection · **DESCRIPTION** Use a language that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid. For example, languages such as Java, Ruby, and Lisp perform automatic garbage collection that releases memory for objects that have been deallocated.
- **PHASE** Implementation · **DESCRIPTION** It is good practice to be responsible for freeing all resources you allocate and to be consistent with how and where you free memory in a function. If you allocate memory that you intend to free upon completion of the function, you must be sure to free the memory at all exit points for that function including error conditions.
- **PHASE** Implementation · **DESCRIPTION** Memory should be allocated/freed using matching functions such as malloc/free, new/delete, and new[]/delete[].
- **PHASE** Implementation · **DESCRIPTION** When releasing a complex object or structure, ensure that you properly dispose of all of its member components, not just the object itself.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:664:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:405:VIEW ID:1000 NATURE:CanPrecede:CWE ID:619:VIEW ID:1000

**Related attack patterns (CAPEC):** 125 130 131 494 495 496 666

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Improper resource shutdown or release
- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Unreleased Resource
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A9 · **ENTRY NAME** Denial of Service · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** FIO42-C · **ENTRY NAME** Close files when they are no longer needed · **MAPPING FIT** CWE More Abstract
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM31-C · **ENTRY NAME** Free dynamically allocated memory when no longer needed · **MAPPING FI

## Notes

::TYPE:Relationship:NOTE:Overlaps memory leaks, asymmetric resource consumption, malformed input errors.::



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
