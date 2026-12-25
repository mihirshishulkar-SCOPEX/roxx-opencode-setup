---
name: cwe-623-unsafe-activex-control-marked-safe-for-scripting
description: "CWE-623 — Unsafe ActiveX Control Marked Safe For Scripting. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-623 — Unsafe ActiveX Control Marked Safe For Scripting

**ID:** CWE-623  ·  **Category:** cwe  ·  **Tags:** cwe, variant, unsafe, activex, control, marked, safe, scripting

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product includes an ActiveX control that is intended for restricted use, but the control has been marked as safe-for-scripting.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Web Based · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **IMPACT** Execute Unauthorized Code or Commands · **NOTE** Attackers may be able to use dangerous functionality via a web page that accesses the control, which can lead to different resultant vulnerabilities, depending on the control's behavior.

### Observed examples

- **REFERENCE** CVE-2007-0617 · **DESCRIPTION** control allows attackers to add malicious email addresses to bypass spam limits · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-0617
- **REFERENCE** CVE-2007-0219 · **DESCRIPTION** web browser uses certain COM objects as ActiveX · **LINK** https://www.cve.org/CVERecord?id=CVE-2007-0219
- **REFERENCE** CVE-2006-6510 · **DESCRIPTION** kiosk allows bypass to read files · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-6510

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** During development, do not mark it as safe for scripting.
- **PHASE** System Configuration · **DESCRIPTION** After distribution, you can set the kill bit for the control so that it is not accessible from Internet Explorer.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:267:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:618:VIEW ID:1000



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
