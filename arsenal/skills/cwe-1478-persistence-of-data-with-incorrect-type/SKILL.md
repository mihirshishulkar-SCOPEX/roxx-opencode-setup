---
name: cwe-1478-persistence-of-data-with-incorrect-type
description: "CWE-1478 — Persistence of Data with Incorrect Type. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1478 — Persistence of Data with Incorrect Type

**ID:** CWE-1478  ·  **Category:** cwe  ·  **Tags:** cwe, base, persistence, data, incorrect, type

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses a persistent storage mechanism that expects data to be of a certain type, but the functionality that populates the persistent storage does so in a way that allows for data with incorrect types to be persisted.

## Where it shows up

**Applicable platforms**

- **LANGUAGE NAME** PHP · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** JavaScript · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Java · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE CLASS** Interpreted · **LANGUAGE PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Client Server · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** This weakness can be introduced when the application's design does not define or enforce structural/type invariants at persistence boundaries - i.e., no contract is established for what a valid persisted state looks like before it is written or before it is rehydrated.
- **PHASE** Implementation · **NOTE** Even where a valid structure is intended, this weakness is introduced when application logic (serialization, ORM mapping, encoding/decoding, or normalization routines) transforms data into a structurally inconsistent form before persisting it, and no validation step is added at write-time or read-time to catch the inconsistency. When a persistent storage is created and used as part of an application, it is often assumed by the downstream consumer that the data types will remain structurally consistent. If the upstream application stores a 

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Given a dataset of known vulnerable code patterns (persisted data that is read and used without a preceding type/shape check), automated tools can search a codebase for structurally similar patterns regardless of variable names or exact logic shape. Since this weakness is an application logic flaw in how the app operates, it requires knowing the necessary locations and inputs, comparing behavior end-to-end - so tools can search for this pattern across source code in any shape. · **EFFECTIVENESS** Moderate
- **METHOD** Manual Static Analysis - Source Code · **DESCRIPTION** Manually review source code to identify locations where data is retrieved from persistent storage (database, session, cache) and used without a type or structure check (e.g., missing instanceof, is_object, property_exists, or schema validation). · **EFFECTIVENESS** Moderate
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Automated tooling can probe live applications by submitting known trigger patterns (malformed/mixed-type input) to common entry points such as authentication flows, then observing whether the application later fails, behaves incons

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Instability · **LIKELIHOOD** High · **NOTE** Persisted state corruption can propagate across requests, leading to persistent authentication failure or functional unavailability affecting some or all users, not just the original triggering request. In some observed cases, the corrupted state disrupted application access entirely, rendering core functionality unusable until the underlying persisted state was manually corrected. The specific manifestation is highly dependent on application context; how a given codebase handles the resulting inconsistent state determines whether the outcome is a contained error, a degraded feature, or a full outage.
- **SCOPE** Authentication · **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **LIKELIHOOD** Medium · **NOTE** When corrupted state desynchronizes authentication or authorization logic, downstream modules may make incorrect trust decisions based on the invalid structure, potentially enabling bypass or privilege escalation. In one observed case, corrupted state led to an account-takeover-like

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Define and enforce an explicit structural/type contract at every persistence boundary - i.e., specify what a valid persisted record looks like before it is ever written or read, rather than relying on an implicit assumption that data will always arrive in its expected shape (type). · **EFFECTIVENESS** High
- **PHASE** Implementation · **DESCRIPTION** Validate the structure and type of any value retrieved from persistent storage (database, session, cache, or similar) before it is used, rather than assuming that the value matches the type it was originally written as. In weakly-typed or dynamically-typed languages, this means explicit checks such as `is_object()`/`instanceof` (PHP), `isinstance()` (Python), type assertions with the comma ok idiom (Go), or `instanceof` (JavaScript) before accessing properties or methods on the retrieved value. · **EFFECTIVENESS** High
- **PHASE** Implementation · **DESCRIPTION** Validate and normalize data before it is persisted, not only when it is read back. This includes enforcing input validation at entry points (addressing CWE-20-style precursors) and ensuring that any transformation applied to the data (serialization, ORM mapping, encoding/decoding) produces output that conforms to the expected structure before it is written to storage. · **EFFECTIVENESS** Moderate
- **PHASE** Implementation · **DESCRIPTION** In languages or systems where a persisted value's actual type must be reconstr

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:664:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:843:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:1287:VIEW ID:1000:ORDINAL:Primary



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
