---
name: cwe-330-use-of-insufficiently-random-values
description: "CWE-330 — Use of Insufficiently Random Values. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-330 — Use of Insufficiently Random Values

**ID:** CWE-330  ·  **Category:** cwe  ·  **Tags:** cwe, class, insufficiently, random, values

**Abstraction:** Class · **Status:** Stable · **Category:** CWE Weakness

## What it is

The product uses insufficiently random numbers or values in a security context that depends on unpredictable numbers.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Computers are deterministic machines, and as such are unable to produce true randomness. Pseudo-Random Number Generators (PRNGs) approximate randomness algorithmically, starting with a seed from which subsequent values are calculated. There are two types of PRNGs: statistical and cryptographic. Statistical PRNGs provide useful statistical properties, but their output is highly predictable and forms an easy to reproduce numeric stream that is unsuitable for use in cases where security depends on generated values being unpredictable. Cryptographic PRNGs address this problem by generating output that is more difficult to predict. For a value to be cryptographically secure, it must be impossible or highly improbable for an attacker to distinguish between it and a truly random value.

**Modes of introduction**

- **PHASE** Architecture and Design
- **PHASE** Implementation · **NOTE** REALIZATION: This weakness is caused during implementation of an architectural security tactic.

**Functional areas**

- Cryptography
- Authentication
- Session Management

## Detection methods

- **METHOD** Black Box · **DESCRIPTION** Use monitoring tools that examine the software's process as it interacts with the operating system and the network. This technique is useful in cases when source code is unavailable, if the software was not developed by you, or if you want to verify that the build phase did not introduce any new weaknesses. Examples include debuggers that directly attach to the running process; system-call tracing utilities such as truss (Solaris) and strace (Linux); system activity monitors such as FileMon, RegMon, Process Monitor, and other Sysinternals utilities (Windows); and sniffers and protocol analyzers that monitor network traffic. Attach the monitor to the process and look for library functions that indicate when randomness is being used. Run the process multiple times to see if the seed changes. Look for accesses of devices or equivalent resources that are commonly used for strong (or weak) randomness, such as /dev/urandom on Linux. Look for library or system calls that access predictable information such as process IDs and system time.
- **METHOD** Automated Static Analysis - Binary or Bytecode · **DESCRIPTION** According to SOAR [REF-1479], the 

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **SCOPE** Other · **IMPACT** Other · **NOTE** When a protection mechanism relies on random values to restrict access to a sensitive resource, such as a session ID or a seed for generating a cryptographic key, then the resource being protected could be accessed by guessing the ID or key.
- **SCOPE** Access Control · **SCOPE** Other · **IMPACT** Bypass Protection Mechanism · **IMPACT** Other · **NOTE** If product relies on unique, unguessable IDs to identify a resource, an attacker might be able to guess an ID for a resource that is owned by another user. The attacker could then read the resource, or pre-create a resource with the same ID to prevent the legitimate program from properly sending the resource to the intended user. For example, a product might maintain session information in a file whose name is based on a username. An attacker could pre-create this file for a victim user, then set the permissions so that the application cannot generate the session for the victim, preventing the victim from using the application.
- **SCOPE** Access Control · **IMPACT** Bypass Protection Mechanism · **IMPACT** Gain Privileges or Assume Identity · **NOTE** Whe

### Observed examples

- **REFERENCE** CVE-2021-3692 · **DESCRIPTION** PHP framework uses mt_rand() function (Marsenne Twister) when generating tokens · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-3692
- **REFERENCE** CVE-2020-7010 · **DESCRIPTION** Cloud application on Kubernetes generates passwords using a weak random number generator based on deployment time. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-7010
- **REFERENCE** CVE-2009-3278 · **DESCRIPTION** Crypto product uses rand() library function to generate a recovery key, making it easier to conduct brute force attacks. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-3278
- **REFERENCE** CVE-2009-3238 · **DESCRIPTION** Random number generator can repeatedly generate the same value. · **LINK** https://www.cve.org/CVERecord?id=CVE-2009-3238
- **REFERENCE** CVE-2009-2367 · **DESCRIPTION** Web application generates predictable session ID

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Use a well-vetted algorithm that is currently considered to be strong by experts in the field, and select well-tested implementations with adequate length seeds. In general, if a pseudo-random number generator is not advertised as being cryptographically secure, then it is probably a statistical PRNG and should not be used in security-sensitive contexts. Pseudo-random number generators can produce predictable numbers if the generator is known and the seed can be guessed. A 256-bit seed is a good starting point for producing a random enough number.
- **PHASE** Implementation · **DESCRIPTION** Consider a PRNG that re-seeds itself as needed from high quality pseudo-random output sources, such as hardware devices.
- **PHASE** Architecture and Design Requirements · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use products or modules that conform to FIPS 140-2 [REF-267] to avoid obvious entropy problems. Consult FIPS 140-2 Annex C (Approved Random Number Generators).

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:693:VIEW ID:1000:ORDINAL:Primary NATURE:CanPrecede:CWE ID:804:VIEW ID:1000

**Related attack patterns (CAPEC):** 112 485 59

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Randomness and Predictability
- **TAXONOMY NAME** 7 Pernicious Kingdoms · **ENTRY NAME** Insecure Randomness
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A2 · **ENTRY NAME** Broken Access Control · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** CON33-C · **ENTRY NAME** Avoid race conditions when using library functions · **MAPPING FIT** Imprecise
- **TAXONOMY NAME** CERT C Secure Coding · **ENTRY ID** MSC30-C · **ENTRY NAME** Do not use the rand() function for generating pseudorandom numbers · **MAP

## Notes

::TYPE:Relationship:NOTE:This can be primary to many other weaknesses such as cryptographic errors, authentication errors, symlink following, information leaks, and others.::TYPE:Maintenance:NOTE:As of CWE 4.3, CWE-330 and its descendants are being investigated by the CWE crypto team to identify gaps related to randomness and unpredictability, as well as the relationships between randomness and cryptographic primitives. This subtree analysis might result in the addition or deprecation of existing entries; the reorganization of relationships in some views, e.g. the research view (CWE-1000); more consistent use of terminology; and/or significant modifications to related entries.::TYPE:Maintenance:NOTE:As of CWE 4.5, terminology related to randomness, entropy, and predictability can vary wide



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
