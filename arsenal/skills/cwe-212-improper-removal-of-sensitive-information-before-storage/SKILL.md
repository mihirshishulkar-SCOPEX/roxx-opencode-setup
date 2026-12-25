---
name: cwe-212-improper-removal-of-sensitive-information-before-storage
description: "CWE-212 — Improper Removal of Sensitive Information Before Storage or Transfer. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-212 — Improper Removal of Sensitive Information Before Storage or Transfer

**ID:** CWE-212  ·  **Category:** cwe  ·  **Tags:** cwe, base, removal, sensitive, information, before, storage, transfer

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product stores, transfers, or shares a resource that contains sensitive information, but it does not properly remove/redact that information before the product makes the resource available to unauthorized actors.

### Extended description

Resources that may contain sensitive data include documents, packets, messages, databases, etc. While this data may be useful to an individual user or small set of users who share the resource, it may need to be removed before the resource can be shared outside of the trusted group. The process of removal is sometimes called redacting, cleansing, or scrubbing. For example, a product for editing documents might not remove sensitive data such as reviewer comments or the local pathname where the document is stored. Or, a proxy might not remove an internal IP address from headers before making an outgoing request to an Internet site.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.
- **PHASE** Operation

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Tools are available to analyze documents (such as PDF, Word, etc.) to look for private information such as names, addresses, etc.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Files or Directories · **IMPACT** Read Application Data · **NOTE** Sensitive data may be exposed to an unauthorized actor in another control sphere. This may have a wide range of secondary consequences that will depend on what data is exposed. One possibility is the exposure of system data - such as file locations, software versions, or device data - that allow an attacker to craft a specific, more effective attack. Alternately, insufficient redaction of Private Personal Information (PPI), Personally Identifiable Information (PII), or other types of information might not harm the secure operation of the product itself, but could be violations of expectations by the product's users.

### Observed examples

- **REFERENCE** CVE-2023-1974 · **DESCRIPTION** product does not remove EXIF data from images, which can include GPS coordinates · **LINK** https://www.cve.org/CVERecord?id=CVE-2023-1974
- **REFERENCE** CVE-2020-26220 · **DESCRIPTION** Customer relationship management (CRM) product does not strip Exif data from images · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-26220
- **REFERENCE** CVE-2019-3733 · **DESCRIPTION** Cryptography library does not clear heap memory before release · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-3733
- **REFERENCE** CVE-2005-0406 · **DESCRIPTION** Some image editors modify a JPEG image, but the original EXIF thumbnail image is left intact within the JPEG. (Also an interaction error). · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-0406
- **REFERENCE** CVE-2002-0704 · **DESCRIPTION** NAT feature in firewall leaks internal IP addresses in ICMP

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Clearly specify which information should be regarded as private or sensitive, and require that the product offers functionality that allows the user to cleanse the sensitive information from the resource before it is published or exported to other parties.
- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Compartmentalize the system to have safe areas where trust boundaries can be unambiguously drawn. Do not allow sensitive data to go outside of the trust boundary and always be careful when interfacing with a compartment outside of the safe area. Ensure that appropriate compartmentalization is built into the system design, and the compartmentalization allows for and reinforces privilege separation functionality. Architects and designers should rely on the principle of least privilege to decide the appropriate time to use privileges and the time to drop privileges.
- **PHASE** Implementation Operation · **STRATEGY** Attack Surface Reduction · **DESCRIPTION** Some tools can automatically analyze documents to redact, strip, or sanitize private information, although some human review might be necessary. Tools may vary in terms of which document formats can be processed. When calling an external program to automatically generate or convert documents, invoke the program with any available options that avoid generating sensitive metadata. Some formats have well-defined fields that could contain pri

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:669:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:669:VIEW ID:1003:ORDINAL:Primary NATURE:CanPrecede:CWE ID:201:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 168

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Cross-Boundary Cleansing Infoleak

## Notes

::TYPE:Relationship:NOTE:This entry is intended to be different from resultant information leaks, including those that occur from improper buffer initialization and reuse, improper encryption, interaction errors, and multiple interpretation errors. This entry could be regarded as a privacy leak, depending on the type of information that is leaked.::TYPE:Relationship:NOTE:There is a close association between CWE-226 and CWE-212. The difference is partially that of perspective. CWE-226 is geared towards the final stage of the resource lifecycle, in which the resource is deleted, eliminated, expired, or otherwise released for reuse. Technically, this involves a transfer to a different control sphere, in which the original contents of the resource are no longer relevant. CWE-212, however, is i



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
