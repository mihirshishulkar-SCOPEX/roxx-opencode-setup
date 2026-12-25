---
name: cwe-213-exposure-of-sensitive-information-due-to-incompatible-po
description: "CWE-213 — Exposure of Sensitive Information Due to Incompatible Policies. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-213 — Exposure of Sensitive Information Due to Incompatible Policies

**ID:** CWE-213  ·  **Category:** cwe  ·  **Tags:** cwe, base, exposure, sensitive, information, incompatible, policies

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product's intended functionality exposes information to certain actors in accordance with the developer's security policy, but this information is regarded as sensitive according to the intended security policies of other stakeholders such as the product's administrator, users, or others whose information is being processed.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Policy · **NOTE** This can occur when the product's policy does not account for all relevant stakeholders, or when the policies of other stakeholders are not interpreted properly.
- **PHASE** Requirements · **NOTE** This can occur when requirements do not explicitly account for all relevant stakeholders.
- **PHASE** Architecture and Design · **NOTE** Communications or data exchange frameworks may be chosen that exchange or provide access to more information than strictly needed.
- **PHASE** Implementation · **NOTE** This can occur when the developer does not properly track the flow of sensitive information and how it is exposed, e.g., via an API.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Application Data

### Observed examples

- **REFERENCE** CVE-2002-1725 · **DESCRIPTION** Script calls phpinfo() · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1725
- **REFERENCE** CVE-2004-0033 · **DESCRIPTION** Script calls phpinfo() · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-0033
- **REFERENCE** CVE-2003-1181 · **DESCRIPTION** Script calls phpinfo() · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-1181
- **REFERENCE** CVE-2004-1422 · **DESCRIPTION** Script calls phpinfo() · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1422
- **REFERENCE** CVE-2004-1590 · **DESCRIPTION** Script calls phpinfo() · **LINK** https://www.cve.org/CVERecord?id=CVE-2004-1590
- **REFERENCE** CVE-2003-1038 · **DESCRIPTION** Product lists DLLs and full pathnames. · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-1038
- **REFERENCE** CVE-2005-1205 · **DESCRIPTION** Telnet protocol allows servers to obtain sensitive environment

## Remediation

- **PHASE** Requirements Architecture and Design · **DESCRIPTION** When handling information, the developer must consider whether the information is regarded as sensitive by different stakeholders, such as users or administrators. Each stakeholder effectively has its own intended security policy that the product is expected to uphold. When a developer does not treat that information as sensitive, this can introduce a vulnerability that violates the expectations of the product's users.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:200:VIEW ID:1000:ORDINAL:Primary

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Intended information leak

## Notes

::TYPE:Maintenance:NOTE:This entry is being considered for deprecation. It overlaps many other entries related to information exposures. It might not be essential to preserve this entry, since other key stakeholder policies are covered elsewhere, e.g. personal privacy leaks (CWE-359) and system-level exposures that are important to system administrators (CWE-497).::TYPE:Theoretical:NOTE:In vulnerability theory terms, this covers cases in which the developer's Intended Policy allows the information to be made available, but the information might be in violation of a Universal Policy in which the product's administrator should have control over which information is considered sensitive and therefore should not be exposed.::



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
