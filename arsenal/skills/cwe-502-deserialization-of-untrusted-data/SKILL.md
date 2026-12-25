---
name: cwe-502-deserialization-of-untrusted-data
description: "CWE-502 — Deserialization of Untrusted Data. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-502 — Deserialization of Untrusted Data

**ID:** CWE-502  ·  **Category:** cwe  ·  **Tags:** cwe, base, deserialization, untrusted, data

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product deserializes untrusted data without sufficiently ensuring that the resulting data will be valid.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Ruby · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** JavaScript · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY NAME** AI/ML · **TECHNOLOGY PREVALENCE** Often

**Background**

- Serialization and deserialization refer to the process of taking program-internal object-related data, packaging it in a way that allows the data to be externally stored or transferred (serialization), then extracting the serialized data to reconstruct the original object (deserialization).

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** OMISSION: This weakness is caused by missing a security tactic during the architecture and design phase.
- **PHASE** Implementation

**Alternate terms**

- **TERM** Marshaling/Marshalling, Unmarshaling/Unmarshalling · **DESCRIPTION** Marshaling and unmarshaling are effectively synonyms for serialization and deserialization, respectively.
- **TERM** Pickling, Unpickling · **DESCRIPTION** In Python, the pickle functionality is used to perform serialization and deserialization.
- **TERM** PHP Object Injection · **DESCRIPTION** Some PHP application researchers use this term when attacking unsafe use of the unserialize() function; but it is also used for CWE-915.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **IMPACT** Modify Application Data · **IMPACT** Unexpected State · **NOTE** Attackers can modify unexpected objects or data that was assumed to be safe from modification. Deserialized data or code could be modified without using the provided accessor functions, or unexpected functions could be invoked.
- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (CPU) · **NOTE** If a function is making an assumption on when to terminate, based on a sentry in a string, it could easily never terminate.
- **SCOPE** Other · **IMPACT** Varies by Context · **NOTE** The consequences can vary widely, because it depends on which objects or methods are being deserialized, and how they are used. Making an assumption that the code in the deserialized object is valid is dangerous and can enable exploitation. One example is attackers using gadget chains to perform unauthorized actions, such as generating a shell.

### Observed examples

- **REFERENCE** CVE-2024-37052 · **DESCRIPTION** insecure deserialization in platform for managing AI/ML applications and models allows code execution via a crafted pickled object in a model file · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-37052
- **REFERENCE** CVE-2024-37288 · **DESCRIPTION** deserialization of untrusted YAML data in dashboard for data query and visualization of Elasticsearch data · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-37288
- **REFERENCE** CVE-2024-9314 · **DESCRIPTION** PHP object injection in WordPress plugin for AI-based SEO · **LINK** https://www.cve.org/CVERecord?id=CVE-2024-9314
- **REFERENCE** CVE-2019-12799 · **DESCRIPTION** Chain: bypass of untrusted deserialization issue (CWE-502) by using an assumed-trusted class (CWE-183) · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-12799
- **REFERENCE** CVE-2015-8103 · **DESCRIPTION** Deseria

## Remediation

- **PHASE** Architecture and Design Implementation · **DESCRIPTION** If available, use the signing/sealing features of the programming language to assure that deserialized data has not been tainted. For example, a hash-based message authentication code (HMAC) could be used to ensure that data has not been modified.
- **PHASE** Implementation · **DESCRIPTION** When deserializing data, populate a new object rather than just deserializing. The result is that the data flows through safe input validation and that the functions are safe.
- **PHASE** Implementation · **DESCRIPTION** Explicitly define a final object() to prevent deserialization.
- **PHASE** Architecture and Design Implementation · **DESCRIPTION** Make fields transient to protect them from deserialization. An attempt to serialize and then deserialize a class containing transient fields will result in NULLs where the transient data should be. This is an excellent way to prevent time, environment-based, or sensitive variables from being carried over and used improperly.
- **PHASE** Implementation · **DESCRIPTION** Avoid having unnecessary types or gadgets (a sequence of instances and method invocations that can self-execute during the deserialization process, often found in libraries) available that can be leveraged for malicious ends. This limits the potential for unintended or unauthorized types and gadgets to be leveraged by the attacker. Add only acceptable classes to an allowlist. Note: new gadgets are constantly b

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:913:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:913:VIEW ID:1003:ORDINAL:Primary NATURE:PeerOf:CWE ID:915:VIEW ID:1000

**Related attack patterns (CAPEC):** 586

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Deserialization of untrusted data
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SER01-J · **ENTRY NAME** Do not deviate from the proper signatures of serialization methods
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SER03-J · **ENTRY NAME** Do not serialize unencrypted, sensitive data
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SER06-J · **ENTRY NAME** Make defensive copies of private mutable components during deseria

## Notes

::TYPE:Maintenance:NOTE:The relationships between CWE-502 and CWE-915 need further exploration. CWE-915 is more narrowly scoped to object modification, and is not necessarily used for deserialization.::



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
