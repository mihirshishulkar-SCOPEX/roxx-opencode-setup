---
name: cwe-1299-missing-protection-mechanism-for-alternate-hardware-int
description: "CWE-1299 — Missing Protection Mechanism for Alternate Hardware Interface. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1299 — Missing Protection Mechanism for Alternate Hardware Interface

**ID:** CWE-1299  ·  **Category:** cwe  ·  **Tags:** cwe, base, protection, mechanism, alternate, hardware, interface

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The lack of protections on alternate paths to access control-protected assets (such as unprotected shadow registers and other external facing unguarded interfaces) allows an attacker to bypass existing protections to the asset that are only performed against the primary path.

### Extended description

An asset inside a chip might have access-control protections through one interface. However, if all paths to the asset are not protected, an attacker might compromise the asset through alternate paths. These alternate paths could be through shadow or mirror registers inside the IP core, or could be paths from other external-facing interfaces to the IP core or SoC. Consider an SoC with various interfaces such as UART, SMBUS, PCIe, USB, etc. If access control is implemented for SoC internal registers only over the PCIe interface, then an attacker could still modify the SoC internal registers through alternate paths by coming through interfaces such as UART, SMBUS, USB, etc. Alternatively, attackers might be able to bypass existing protections by exploiting unprotected, shadow registers. Shadow registers and mirror registers typically refer to registers that can be accessed from multiple addresses. Writing to or reading from the aliased/mirrored address has the same effect as writing to the address of the main register. They are typically implemented within an IP core or SoC to temporarily hold certain data. These data will later be updated to the main register, and both registers wil

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Microcontroller Hardware · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Processor Hardware · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Bus/Interface Hardware · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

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

- **SCOPE** Confidentiality · **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Access Control · **IMPACT** Modify Memory · **IMPACT** Read Memory · **IMPACT** DoS: Resource Consumption (Other) · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Alter Execution Logic · **IMPACT** Bypass Protection Mechanism · **IMPACT** Quality Degradation · **LIKELIHOOD** High

### Observed examples

- **REFERENCE** CVE-2022-38399 · **DESCRIPTION** Missing protection mechanism on serial connection allows for arbitrary OS command execution. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-38399
- **REFERENCE** CVE-2020-9285 · **DESCRIPTION** Mini-PCI Express slot does not restrict direct memory access. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-9285
- **REFERENCE** CVE-2020-8004 · **DESCRIPTION** When the internal flash is protected by blocking access on the Data Bus (DBUS), it can still be indirectly accessed through the Instruction Bus (IBUS). · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-8004
- **REFERENCE** CVE-2017-18293 · **DESCRIPTION** When GPIO is protected by blocking access to corresponding GPIO resource registers, protection can be bypassed by writing to the corresponding banked GPIO registers instead. · **LINK** https://www.cve.org/CVERecord?id=CVE-20

## Remediation

- **PHASE** Requirements · **DESCRIPTION** Protect assets from accesses against all potential interfaces and alternate paths. · **EFFECTIVENESS** Defense in Depth
- **PHASE** Architecture and Design · **DESCRIPTION** Protect assets from accesses against all potential interfaces and alternate paths. · **EFFECTIVENESS** Defense in Depth
- **PHASE** Implementation · **DESCRIPTION** Protect assets from accesses against all potential interfaces and alternate paths. · **EFFECTIVENESS** Defense in Depth

## Related

**Related weaknesses:** NATURE:PeerOf:CWE ID:1191:VIEW ID:1194:ORDINAL:Primary NATURE:ChildOf:CWE ID:420:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:288:VIEW ID:1000 NATURE:ChildOf:CWE ID:1220:VIEW ID:1000

**Related attack patterns (CAPEC):** 457 554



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
