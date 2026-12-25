---
name: cwe-836-use-of-password-hash-instead-of-password-for-authenticat
description: "CWE-836 — Use of Password Hash Instead of Password for Authentication. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-836 — Use of Password Hash Instead of Password for Authentication

**ID:** CWE-836  ·  **Category:** cwe  ·  **Tags:** cwe, base, password, hash, instead, authentication

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product includes a client that computes a hash of a password and sends the hash to another component, which compares the supplied hash to the hash obtained from a data store of password hashes.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.
- **PHASE** Architecture and Design · **NOTE** Some authentication mechanisms rely on the client to generate the hash for a password, possibly to reduce load on the server or avoid sending the password across the network.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Access Control · **SCOPE** Authentication · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **NOTE** An attacker could bypass the authentication routine without knowing the original password. The attacker could obtain a copy of the hash (e.g., through a separate weakness against a database of authentication credentials), then use a modified client to replay the stolen hash. As a result, the server-side comparison against a client-side hash does not provide any more security than the use of passwords without hashing.

### Observed examples

- **REFERENCE** CVE-2009-1283 · **DESCRIPTION** Product performs authentication with user-supplied password hashes that can be obtained from a separate SQL injection vulnerability (CVE-2009-1282). · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-1283
- **REFERENCE** CVE-2005-3435 · **DESCRIPTION** Product allows attackers to bypass authentication by obtaining the password hash for another user and specifying the hash in the pwd argument. · **LINK** https://www.cve.org/CVERecord?id=CVE-2005-3435

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:1390:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:602:VIEW ID:1000

**Related attack patterns (CAPEC):** 644 652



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
