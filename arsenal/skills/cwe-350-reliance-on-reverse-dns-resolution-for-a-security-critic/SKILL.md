---
name: cwe-350-reliance-on-reverse-dns-resolution-for-a-security-critic
description: "CWE-350 — Reliance on Reverse DNS Resolution for a Security-Critical Action. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-350 — Reliance on Reverse DNS Resolution for a Security-Critical Action

**ID:** CWE-350  ·  **Category:** cwe  ·  **Tags:** cwe, variant, reliance, reverse, resolution, security, critical, action

**Abstraction:** Variant · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product performs reverse DNS resolution on an IP address to obtain the hostname and make a security decision, but it does not properly ensure that the IP address is truly associated with the hostname.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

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

- **SCOPE** Access Control · **IMPACT** Gain Privileges or Assume Identity · **IMPACT** Bypass Protection Mechanism · **NOTE** Attackers can spoof DNS names by either (1) compromising a DNS server and modifying its records (sometimes called DNS cache poisoning), or (2) having legitimate control over a DNS server associated with their IP address. It may be difficult for the product to detect if a trusted DNS server has been compromised. When the product performs a reverse DNS resolution for an IP address, if an attacker controls the DNS server for that IP address, then the attacker can cause the server to return an arbitrary hostname. As a result, the attacker may be able to bypass authentication, cause the wrong hostname to be recorded in log files to hide activities, or perform other attacks.

### Observed examples

- **REFERENCE** CVE-2001-1488 · **DESCRIPTION** Does not do double-reverse lookup to prevent DNS spoofing. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1488
- **REFERENCE** CVE-2001-1500 · **DESCRIPTION** Does not verify reverse-resolved hostnames in DNS. · **LINK** https://www.cve.org/CVERecord?id=CVE-2001-1500
- **REFERENCE** CVE-2000-1221 · **DESCRIPTION** Authentication bypass using spoofed reverse-resolved DNS hostnames. · **LINK** https://www.cve.org/CVERecord?id=CVE-2000-1221
- **REFERENCE** CVE-2002-0804 · **DESCRIPTION** Authentication bypass using spoofed reverse-resolved DNS hostnames. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-0804
- **REFERENCE** CVE-2001-1155 · **DESCRIPTION** Filter does not properly check the result of a reverse DNS lookup, which could allow remote attackers to bypass intended access restrictions via DNS spoofing. · **LINK** https://www.

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Use other means of identity verification that cannot be simply spoofed. Possibilities include a username/password or certificate.
- **PHASE** Implementation · **DESCRIPTION** Perform proper forward and reverse DNS lookups to detect DNS spoofing.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:290:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:807:VIEW ID:1000 NATURE:CanPrecede:CWE ID:923:VIEW ID:1000

**Related attack patterns (CAPEC):** 142 275 73 89

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Improperly Trusted Reverse DNS
- **TAXONOMY NAME** CLASP · **ENTRY NAME** Trusting self-reported DNS name
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP29 · **ENTRY NAME** Faulty endpoint authentication

## Notes

::TYPE:Maintenance:NOTE:CWE-350, CWE-247, and CWE-292 were merged into CWE-350 in CWE 2.5. CWE-247 was originally derived from Seven Pernicious Kingdoms, CWE-350 from PLOVER, and CWE-292 from CLASP. All taxonomies focused closely on the use of reverse DNS for authentication of incoming requests.::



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
