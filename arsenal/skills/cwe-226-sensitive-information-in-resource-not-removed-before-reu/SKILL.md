---
name: cwe-226-sensitive-information-in-resource-not-removed-before-reu
description: "CWE-226 — Sensitive Information in Resource Not Removed Before Reuse. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-226 — Sensitive Information in Resource Not Removed Before Reuse

**ID:** CWE-226  ·  **Category:** cwe  ·  **Tags:** cwe, base, sensitive, information, resource, removed, before, reuse

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product releases a resource such as memory or a file so that it can be made available for reuse, but it does not clear or zeroize the information contained in the resource before the product performs a critical state transition or makes the resource available for reuse by other entities.

### Extended description

When resources are released, they can be made available for reuse. For example, after memory is de-allocated, an operating system may make the memory available to another process, or disk space may be reallocated when a file is deleted. Since removing information requires time and additional resources, operating systems do not usually clear the previously written information. Even when the resource is reused by the same process, this weakness can arise when new data is not as large as the old data, which leaves portions of the old data still available. Equivalent errors can occur in other situations where the length of data is variable but the associated data structure is not. If memory is not cleared after use, the information may be read by less trustworthy parties when the memory is reallocated. This weakness can apply in hardware, such as when a device or system switches between power, sleep, or debug states during normal operation, or when execution changes to different users or privilege levels.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Memory Management
- Networking

**Affected resources**

- Memory

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** Write a known pattern into each sensitive location. Trigger the release of the resource or cause the desired state transition to occur. Read data back from the sensitive locations. If the reads are successful, and the data is the same as the pattern that was originally written, the test fails and the product needs to be fixed. Note that this test can likely be automated. · **EFFECTIVENESS** High
- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data

### Observed examples

- **REFERENCE** CVE-2019-3733 · **DESCRIPTION** Cryptography library does not clear heap memory before release · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-3733
- **REFERENCE** CVE-2003-0001 · **DESCRIPTION** Ethernet NIC drivers do not pad frames with null bytes, leading to infoleak from malformed packets. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0001
- **REFERENCE** CVE-2003-0291 · **DESCRIPTION** router does not clear information from DHCP packets that have been previously used · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0291
- **REFERENCE** CVE-2005-1406 · **DESCRIPTION** Products do not fully clear memory buffers when less data is stored into the buffer than previously. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-1406
- **REFERENCE** CVE-2005-1858 · **DESCRIPTION** Products do not fully clear memory buffers when less data is stored into the buff

## Remediation

- **PHASE** Architecture and Design Implementation · **DESCRIPTION** During critical state transitions, information not needed in the next state should be removed or overwritten with fixed patterns (such as all 0's) or random data, before the transition to the next state. · **EFFECTIVENESS** High
- **PHASE** Architecture and Design Implementation · **DESCRIPTION** When releasing, de-allocating, or deleting a resource, overwrite its data and relevant metadata with fixed patterns or random data. Be cautious about complex resource types whose underlying representation might be non-contiguous or change at a low level, such as how a file might be split into different chunks on a file system, even though logical file positions are contiguous at the application layer. Such resource types might require invocation of special modes or APIs to tell the underlying operating system to perform the necessary clearing, such as SDelete (Secure Delete) on Windows, although the appropriate functionality might not be available at the application layer. · **EFFECTIVENESS** High
- **PHASE** Implementation · **DESCRIPTION** Be careful using vfork() and fork() in security sensitive code. The process state will not be cleaned up and will contain traces of data from past use.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:459:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:212:VIEW ID:1000 NATURE:CanPrecede:CWE ID:201:VIEW ID:1000

**Related attack patterns (CAPEC):** 37

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Sensitive Information Uncleared Before Use
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MEM03-C · **ENTRY NAME** Clear sensitive information stored in reusable resources returned for reuse
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP23 · **ENTRY NAME** Exposed Data

## Notes

::TYPE:Relationship:NOTE:There is a close association between CWE-226 and CWE-212. The difference is partially that of perspective. CWE-226 is geared towards the final stage of the resource lifecycle, in which the resource is deleted, eliminated, expired, or otherwise released for reuse. Technically, this involves a transfer to a different control sphere, in which the original contents of the resource are no longer relevant. CWE-212, however, is intended for sensitive data in resources that are intentionally shared with others, so they are still active. This distinction is useful from the perspective of the CWE research view (CWE-1000).::TYPE:Maintenance:NOTE:This entry needs modification to clarify the differences with CWE-212. The description also combines two problems that are distinct 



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
