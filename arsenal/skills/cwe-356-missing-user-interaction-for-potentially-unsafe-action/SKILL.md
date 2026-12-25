---
name: cwe-356-missing-user-interaction-for-potentially-unsafe-action
description: "CWE-356 — Missing User Interaction for Potentially Unsafe Action. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-356 — Missing User Interaction for Potentially Unsafe Action

**ID:** CWE-356  ·  **Category:** cwe  ·  **Tags:** cwe, base, user, interaction, potentially, unsafe, action

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product encounters a situation in which some of its behavior is security-critical and should be authorized by a human before progressing, but it does not properly consult with the human user or its proxy (such as UI approval dialogues or pre-set policies) to determine whether it is allowed to perform the potentially dangerous behavior.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** AI/ML · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** The architecture or design might include a component or potentially dangerous functionality that could effectively act independently.
- **PHASE** Implementation · **NOTE** A bug in the implementation could cause the product to fail to recognize that it is about to perform a dangerous operation requiring a human decision.

**Alternate terms**

- **TERM** Human-in-the-Loop · **DESCRIPTION** Used in various applications, especially for AI/ML applications, to indicate situations in which the human user must be consulted before determining the next action to take.
- **TERM** HITL · **DESCRIPTION** Acronym for Human-in-the-Loop

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Non-Repudiation · **IMPACT** Hide Activities · **NOTE** This makes it easier for attackers to trick users into inflicting damage to their system.

### Observed examples

- **REFERENCE** CVE-2000-0788 · **DESCRIPTION** Document editor runs macros without asking for user approval. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-0788
- **REFERENCE** CVE-2003-0660 · **DESCRIPTION** OS does not prompt the user to download and install ActiveX controls when the system is low on memory. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-0660
- **REFERENCE** CVE-2008-2540 · **DESCRIPTION** Chain: Web browser does not prompt the user before downloading an object that has an unrecognized content type (CWE-356), leading to untrusted search path (CWE-426) on a different OS. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-2540
- **REFERENCE** CVE-2026-10591 · **DESCRIPTION** AI agentic IDE product for cloud service does not consult the Human-in-the-Loop (HITL) in some security-critical decisions, allowing rewrite of its own Model Context Protocol (MCP), le

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Product systems should warn users that a potentially dangerous action may occur if the user proceeds. For example, if the user downloads a file from an unknown source and attempts to execute the file on their machine, then the application's GUI can indicate that the file is unsafe.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:285:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:451:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Product UI does not warn user of unsafe actions

## Notes

::TYPE:Relationship:NOTE:Often resultant, e.g. in unhandled error conditions.::TYPE:Relationship:NOTE:Can overlap privilege errors, conceptually at least.::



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
