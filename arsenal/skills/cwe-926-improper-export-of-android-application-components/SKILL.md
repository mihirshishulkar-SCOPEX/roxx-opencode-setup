---
name: cwe-926-improper-export-of-android-application-components
description: "CWE-926 — Improper Export of Android Application Components. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-926 — Improper Export of Android Application Components

**ID:** CWE-926  ·  **Category:** cwe  ·  **Tags:** cwe, variant, export, android, application, components

**Abstraction:** Variant · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The Android application exports a component for use by other applications, but does not properly restrict which applications can launch the component or access the data it contains.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- There are three types of components that can be exported in an Android application. An Activity is an application component that provides a UI for users to interact with. A typical application will have multiple Activity screens that perform different functions, such as a main Activity screen and a separate settings Activity screen. A Service is an application component that is started by another component to execute an operation in the background, even after the invoking component is terminated. Services do not have a UI component visible to the user. The Content Provider mechanism can be used to share data with other applications or internally within the same application.

**Modes of introduction**

- **PHASE** Architecture and Design

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **SCOPE** Integrity · **IMPACT** Unexpected State · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Instability · **IMPACT** Varies by Context · **NOTE** If access to an exported Activity is not restricted, any application will be able to launch the activity. This may allow a malicious application to gain access to sensitive information, modify the internal state of the application, or trick a user into interacting with the victim application while believing they are still interacting with the malicious application.
- **SCOPE** Availability · **SCOPE** Integrity · **IMPACT** Unexpected State · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Instability · **IMPACT** Varies by Context · **NOTE** If access to an exported Service is not restricted, any application may start and bind to the Service. Depending on the exposed functionality, this may allow a malicious application to perform unauthorized actions, gain access to sensitive information, or corrupt the internal state of the application.
- **SCOPE** Confidentiality · **SCOPE** Integrity · **IMPACT** Read Application Data · **IMPACT** M

## Remediation

- **PHASE** Build and Compilation · **STRATEGY** Attack Surface Reduction · **DESCRIPTION** If they do not need to be shared by other applications, explicitly mark components with android:exported=false in the application manifest.
- **PHASE** Build and Compilation · **STRATEGY** Attack Surface Reduction · **DESCRIPTION** If you only intend to use exported components between related apps under your control, use android:protectionLevel=signature in the xml manifest to restrict access to applications signed by you.
- **PHASE** Build and Compilation Architecture and Design · **STRATEGY** Attack Surface Reduction · **DESCRIPTION** Limit Content Provider permissions (read/write) as appropriate.
- **PHASE** Build and Compilation Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Limit Content Provider permissions (read/write) as appropriate.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:285:VIEW ID:1000:ORDINAL:Primary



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
