---
name: cwe-1475-incomplete-data-state-propagation
description: "CWE-1475 — Incomplete Data/State Propagation. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1475 — Incomplete Data/State Propagation

**ID:** CWE-1475  ·  **Category:** cwe  ·  **Tags:** cwe, class, incomplete, data, state, propagation

**Abstraction:** Class · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product passes control to another component or function, or it performs a state transition, but it does not provide some security-critical data/state that is needed by the receiving component/function.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Other · **IMPACT** Unexpected State · **IMPACT** Varies by Context · **NOTE** The consequences will vary depending on the type of data/state that is omitted, along with the functionality that the data/state supports.
- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism · **NOTE** If the data/state is needed for a security decision, such as authentication or authorization, then this could allow attackers to bypass the intended protection mechanism.

### Observed examples

- **REFERENCE** CVE-2026-58052 · **DESCRIPTION** Chain: File archive product for Windows does not preserve Mark-of-the-Web (MOTW) when extracting an archive (CWE-1475) due to incorrect matching (CWE-697) and canonicalization. · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-58052
- **REFERENCE** CVE-2025-50328 · **DESCRIPTION** File archive product for Windows does not propagate the Zone.Identifier alternate data stream to extracted files, allowing a Mark-of-the-Web (MOTW) bypass. · **LINK** https://www.cve.org/CVERecord?id=CVE-2025-50328
- **REFERENCE** CVE-2026-44394 · **DESCRIPTION** Chain: Identity service does not propagate an expiry for a token (CWE-1475), allowing attackers to bypass intended token lifetime restrictions (CWE-863). · **LINK** https://www.cve.org/CVERecord?id=CVE-2026-44394

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Clearly identify security-critical data/state structures and ensure that they are propagated when necessary. Be careful of error conditions that could redirect control flow in a way that prevents the propagation from occurring.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:664:VIEW ID:1000:ORDINAL:Primary

## Notes

::TYPE:Maintenance:NOTE:This entry was created in CWE 5.0 to address known gaps in CWE coverage. It is not as complete as other new entries that were published in recent years. The CWE Team plans to work with the CWE community to make this entry more complete in later 5.x releases.::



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
