---
name: cwe-273-improper-check-for-dropped-privileges
description: "CWE-273 — Improper Check for Dropped Privileges. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-273 — Improper Check for Dropped Privileges

**ID:** CWE-273  ·  **Category:** cwe  ·  **Tags:** cwe, base, check, dropped, privileges

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product attempts to drop privileges but does not check or incorrectly checks to see if the drop succeeded.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Background**

- In Windows based environments that have access control, impersonation is used so that access checks can be performed on a client identity by a server with higher privileges. By impersonating the client, the server is restricted to client-level security -- although in different threads it may have much higher privileges.

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic. This issue is likely to occur in restrictive environments in which the operating system or application provides fine-grained control over privilege management.

**Affected resources**

- System Process

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **NOTE** If the drop fails, the product will continue to run with the raised privileges, which might provide additional access to unprivileged users. If privileges are not dropped, neither are access rights of the user. Often these rights can be prevented from being dropped.
- **SCOPE** Access Control · **SCOPE** Non-Repudiation · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Hide Activities · **NOTE** If privileges are not dropped, in some cases the system may record actions as the user which is being impersonated rather than the impersonator.

### Observed examples

- **REFERENCE** CVE-2006-4447 · **DESCRIPTION** Program does not check return value when invoking functions to drop privileges, which could leave users with higher privileges than expected by forcing those functions to fail. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-4447
- **REFERENCE** CVE-2006-2916 · **DESCRIPTION** Program does not check return value when invoking functions to drop privileges, which could leave users with higher privileges than expected by forcing those functions to fail. · **LINK** https://www.cve.org/CVERecord?id=CVE-2006-2916

## Remediation

- **PHASE** Architecture and Design · **STRATEGY** Separation of Privilege · **DESCRIPTION** Compartmentalize the system to have safe areas where trust boundaries can be unambiguously drawn. Do not allow sensitive data to go outside of the trust boundary and always be careful when interfacing with a compartment outside of the safe area. Ensure that appropriate compartmentalization is built into the system design, and the compartmentalization allows for and reinforces privilege separation functionality. Architects and designers should rely on the principle of least privilege to decide the appropriate time to use privileges and the time to drop privileges.
- **PHASE** Implementation · **DESCRIPTION** Check the results of all functions that return a value and verify that the value is expected. · **EFFECTIVENESS** High
- **PHASE** Implementation · **DESCRIPTION** In Windows, make sure that the process token has the SeImpersonatePrivilege(Microsoft Server 2003). Code that relies on impersonation for security must ensure that the impersonation succeeded, i.e., that a proper privilege demotion happened.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:754:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:754:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:271:VIEW ID:1000 NATURE:PeerOf:CWE ID:252:VIEW ID:1000

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Failure to check whether privileges were dropped successfully
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** POS37-C · **ENTRY NAME** Ensure that privilege relinquishment is successful · **MAPPING FIT** Exact
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP4 · **ENTRY NAME** Unchecked Status Condition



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
