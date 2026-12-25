---
name: cwe-776-improper-restriction-of-recursive-entity-references-in-d
description: "CWE-776 — Improper Restriction of Recursive Entity References in DTDs. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-776 — Improper Restriction of Recursive Entity References in DTDs

**ID:** CWE-776  ·  **Category:** cwe  ·  **Tags:** cwe, base, restriction, recursive, entity, references, dtds

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product uses XML documents and allows their structure to be defined with a Document Type Definition (DTD), but it does not properly control the number of recursive definitions of entities.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** XML · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation
- **PHASE** Operation

**Alternate terms**

- **TERM** XEE · **DESCRIPTION** XEE is the acronym commonly used for XML Entity Expansion.
- **TERM** Billion Laughs Attack
- **TERM** XML Bomb · **DESCRIPTION** While the XML Bomb term was used in the early years of knowledge of this issue, the XEE term seems to be more commonly used.

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Testing (SAST), can find some instances of this weakness by analyzing source code (or binary/compiled code) without having to execute it. Typically, this is done by building a model of data flow and control flow, then searching for potentially-vulnerable patterns that connect sources (origins of input) with sinks (destinations where the data interacts with external components, a lower layer such as the OS, etc.) · **EFFECTIVENESS** High

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Resource Consumption (Other) · **NOTE** If the DTD contains a large number of nested or recursive entities, this allows the attacker to expand data exponentially when the DTD is parsed, quickly consuming all system resources.

### Observed examples

- **REFERENCE** CVE-2008-3281 · **DESCRIPTION** XEE in XML-parsing library. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-3281
- **REFERENCE** CVE-2011-3288 · **DESCRIPTION** XML bomb / XEE in enterprise communication product. · **LINK** https://www.cve.org/CVERecord?id=CVE-2011-3288
- **REFERENCE** CVE-2011-1755 · **DESCRIPTION** Billion laughs attack in XMPP server daemon. · **LINK** https://www.cve.org/CVERecord?id=CVE-2011-1755
- **REFERENCE** CVE-2009-1955 · **DESCRIPTION** XML bomb in web server module · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-1955
- **REFERENCE** CVE-2003-1564 · **DESCRIPTION** Parsing library allows XML bomb · **LINK** https://www.cve.org/CVERecord?id=CVE-2003-1564

## Remediation

- **PHASE** Operation · **DESCRIPTION** If possible, prohibit the use of DTDs or use an XML parser that limits the expansion of recursive DTD entities.
- **PHASE** Implementation · **DESCRIPTION** Before parsing XML files with associated DTDs, scan for recursive entity declarations and do not continue parsing potentially explosive content.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:674:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:674:VIEW ID:1003:ORDINAL:Primary NATURE:ChildOf:CWE ID:405:VIEW ID:1000

**Related attack patterns (CAPEC):** 197

**Taxonomy mappings**

- **TAXONOMY NAME** WASC · **ENTRY ID** 44 · **ENTRY NAME** XML Entity Expansion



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
