---
name: cwe-1021-improper-restriction-of-rendered-ui-layers-or-frames
description: "CWE-1021 — Improper Restriction of Rendered UI Layers or Frames. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1021 — Improper Restriction of Rendered UI Layers or Frames

**ID:** CWE-1021  ·  **Category:** cwe  ·  **Tags:** cwe, base, restriction, rendered, layers, frames

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The web application does not restrict or incorrectly restricts frame objects or UI layers that belong to another application or domain.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Alternate terms**

- **TERM** Clickjacking
- **TERM** UI Redress Attack
- **TERM** Tapjacking · **DESCRIPTION** Tapjacking is similar to clickjacking, except it is used for mobile applications in which the user taps the application instead of performing a mouse click.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism · **IMPACT** Read Application Data · **IMPACT** Modify Application Data · **NOTE** An attacker can trick a user into performing actions that are masked and hidden from the user's view. The impact varies widely, depending on the functionality of the underlying application. For example, in a social media application, clickjacking could be used to trick the user into changing privacy settings.

### Observed examples

- **REFERENCE** CVE-2017-7440 · **DESCRIPTION** E-mail preview feature in a desktop application allows clickjacking attacks via a crafted e-mail message · **LINK** https://www.cve.org/CVERecord?id=CVE-2017-7440
- **REFERENCE** CVE-2017-5697 · **DESCRIPTION** Hardware/firmware product has insufficient clickjacking protection in its web user interface · **LINK** https://www.cve.org/CVERecord?id=CVE-2017-5697
- **REFERENCE** CVE-2017-4015 · **DESCRIPTION** Clickjacking in data-loss prevention product via HTTP response header. · **LINK** https://www.cve.org/CVERecord?id=CVE-2017-4015
- **REFERENCE** CVE-2016-2496 · **DESCRIPTION** Tapjacking in permission dialog for mobile OS allows access of private storage using a partially-overlapping window. · **LINK** https://www.cve.org/CVERecord?id=CVE-2016-2496
- **REFERENCE** CVE-2015-1241 · **DESCRIPTION** Tapjacking in web browser related to page 

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Use the frame-ancestors directive in the Content Security Policy, which is intended to define restrictions when it comes to allowing embedded content [REF-1544]. · **EFFECTIVENESS** High
- **PHASE** Implementation · **DESCRIPTION** The use of X-Frame-Options (now partially obsolete as of September 2026 [REF-1545]) allows developers of web content to restrict the usage of their application within the form of overlays, frames, or iFrames. The developer can indicate from which domains can frame the content. The concept of X-Frame-Options is well documented, but implementation of this protection mechanism is in development to cover gaps; often, there is a need for allowing frames from multiple domains.
- **PHASE** Implementation · **DESCRIPTION** Use a frame-breaker script in each page that should not be framed. This is very helpful for legacy browsers that do not support the X-Frame-Options security feature previously mentioned (which is now partially obsolete).
- **PHASE** Implementation · **DESCRIPTION** In addition to frames or iframes as previously mentioned, the web application is expected to place restrictions on whether it is allowed to be rendered within objects, embed, or applet elements.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:441:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:610:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:451:VIEW ID:1000

**Related attack patterns (CAPEC):** 103 181 222 504 506 587 654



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
