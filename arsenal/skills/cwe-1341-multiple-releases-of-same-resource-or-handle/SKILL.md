---
name: cwe-1341-multiple-releases-of-same-resource-or-handle
description: "CWE-1341 — Multiple Releases of Same Resource or Handle. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1341 — Multiple Releases of Same Resource or Handle

**ID:** CWE-1341  ·  **Category:** cwe  ·  **Tags:** cwe, base, multiple, releases, same, resource, handle

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product attempts to close or release a resource or handle more than once, without any successful open between the close operations.

### Extended description

Note that while the implementation for most (if not all) resource reservation allocations involve a unique identifier/pointer/symbolic reference, then if this identifier is reused, checking the identifier for resource closure may result in a false state of openness and closing of the wrong resource. For this reason, reuse of identifiers is discouraged.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Rust · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** C++ · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Code typically requires opening handles or references to resources such as memory, files, devices, socket connections, services, etc. When the code is finished with using the resource, it is typically expected to close or release the resource, which indicates to the environment (such as the OS) that the resource can be re-assigned or reused by unrelated processes or actors - or in some cases, within the same process. API functions or other abstractions are often used to perform this release, such as free() or delete() within C/C++, or file-handle close() operations that are used in many languages.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** the implementation or design of resource-management APIs might expect the developer to be responsible for ensuring that such APIs are only called once per release of the resource. If the developer attempts to release the same resource/handle more than once, then the API's expectations are not met.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** For commonly-used APIs and resource types, automated tools often have signatures that can spot this issue.
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Some compiler instrumentation tools such as AddressSanitizer (ASan) can indirectly detect some instances of this weakness.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **SCOPE** Integrity · **IMPACT** DoS: Crash, Exit, or Restart · **LIKELIHOOD** Medium
- **SCOPE** Integrity · **IMPACT** Modify Memory · **IMPACT** Modify Application Data · **NOTE** Depending on the type of resource and the expected API behavior, this could lead to memory corruption, data corruption, or execution path corruption.

### Observed examples

- **REFERENCE** CVE-2019-13351 · **DESCRIPTION** file descriptor double close can cause the wrong file to be associated with a file descriptor. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-13351
- **REFERENCE** CVE-2006-5051 · **DESCRIPTION** Chain: Signal handler contains too much functionality (CWE-828), introducing a race condition (CWE-362) that leads to a double free (CWE-415). · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-5051
- **REFERENCE** CVE-2004-0772 · **DESCRIPTION** Double free resultant from certain error conditions. · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0772

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Change the code's logic so that the resource is only closed once. This might require simplifying or refactoring. This fix can be simple to do in small code blocks, but more difficult when multiple closes are buried within complex conditionals.
- **PHASE** Implementation · **STRATEGY** Refactoring · **DESCRIPTION** It can be effective to implement a flag that is (1) set when the resource is opened, (2) cleared when it is closed, and (3) checked before closing. This approach can be useful when there are disparate cases in which closes must be performed. However, flag-tracking can increase code complexity and requires diligent compliance by the programmer.
- **PHASE** Implementation · **STRATEGY** Refactoring · **DESCRIPTION** When closing a resource, set the resource's associated variable to NULL or equivalent value for the given language. Some APIs will ignore this null value without causing errors. For other APIs, this can lead to application crashes or exceptions, which may still be preferable to corrupting an unintended resource such as memory or data. · **EFFECTIVENESS** Defense in Depth

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:675:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:672:VIEW ID:1000:ORDINAL:Primary

## Notes

::TYPE:Terminology:NOTE:The terms related to release may vary depending on the type of resource, programming language, specification, or framework. Close has been used synonymously for the release of resources like file descriptors and file handles. Return is sometimes used instead of Release. Free is typically used when releasing memory or buffers back into the system for reuse.::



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
