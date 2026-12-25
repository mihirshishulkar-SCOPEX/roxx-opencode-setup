---
name: cwe-494-download-of-code-without-integrity-check
description: "CWE-494 — Download of Code Without Integrity Check. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-494 — Download of Code Without Integrity Check

**ID:** CWE-494  ·  **Category:** cwe  ·  **Tags:** cwe, base, download, code, integrity, check

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product downloads source code or an executable from a remote location and executes the code without sufficiently verifying the origin and integrity of the code.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** OMISSION: This weakness is caused by missing a security tactic during the architecture and design phase.
- **PHASE** Implementation

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** This weakness can be detected using tools and techniques that require manual (human) analysis, such as penetration testing, threat modeling, and interactive tools that allow the tester to record and modify an active session. Specifically, manual static analysis is typically required to find the behavior that triggers the download of code, and to determine whether integrity-checking methods are in use.
- **METHOD** Black Box · **DESCRIPTION** Use monitoring tools that examine the software's process as it interacts with the operating system and the network. This technique is useful in cases when source code is unavailable, if the software was not developed by you, or if you want to verify that the build phase did not introduce any new weaknesses. Examples include debuggers that directly attach to the running process; system-call tracing utilities such as truss (Solaris) and strace (Linux); system activity monitors such as FileMon, RegMon, Process Monitor, and other Sysinternals utilities (Windows); and sniffers and protocol analyzers that monitor network traffic. Attach the monitor to the process and also sniff the network connection. Tr

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Availability · **SCOPE** Confidentiality · **SCOPE** Other · **IMPACT** Execute Unauthorized Code or Commands · **IMPACT** Alter Execution Logic · **IMPACT** Other · **NOTE** An attacker can execute malicious code by compromising the host server, performing DNS spoofing, or modifying the code in transit. Executing untrusted code could compromise the control flow of the program. The untrusted code could execute attacker-controlled commands, read or modify sensitive resources, or prevent the software from functioning correctly for legitimate users.

### Observed examples

- **REFERENCE** CVE-2019-9534 · **DESCRIPTION** Satellite phone does not validate its firmware image. · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-9534
- **REFERENCE** CVE-2021-22909 · **DESCRIPTION** Chain: router's firmware update procedure uses curl with -k (insecure) option that disables certificate validation (CWE-295), allowing adversary-in-the-middle (AITM) compromise with a malicious firmware image (CWE-494). · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-22909
- **REFERENCE** CVE-2008-3438 · **DESCRIPTION** OS does not verify authenticity of its own updates. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-3438
- **REFERENCE** CVE-2008-3324 · **DESCRIPTION** online poker client does not verify authenticity of its own updates. · **LINK** https://www.cve.org/CVERecord?id=CVE-2008-3324
- **REFERENCE** CVE-2001-1125 · **DESCRIPTION** anti-virus product does not ver

## Remediation

- **PHASE** Implementation · **DESCRIPTION** Perform proper forward and reverse DNS lookups to detect DNS spoofing.
- **PHASE** Architecture and Design Operation · **DESCRIPTION** Encrypt the code with a reliable encryption scheme before transmitting.
- **PHASE** Architecture and Design · **STRATEGY** Libraries or Frameworks · **DESCRIPTION** Use a vetted library or framework that does not allow this weakness to occur or provides constructs that make this weakness easier to avoid [REF-1482]. Specifically, it may be helpful to use tools or frameworks to perform integrity checking on the transmitted code. When providing the code that is to be downloaded, such as for automatic updates of the software, then use cryptographic signatures for the code and modify the download clients to verify the signatures. Ensure that the implementation does not contain CWE-295, CWE-320, CWE-347, and related weaknesses. Use code signing technologies such as Authenticode. See references [REF-454] [REF-455] [REF-456].
- **PHASE** Architecture and Design Operation · **STRATEGY** Environment Hardening · **DESCRIPTION** Run your code using the lowest privileges that are required to accomplish the necessary tasks [REF-76]. If possible, create isolated accounts with limited privileges that are only used for a single task. That way, a successful attack will not immediately give the attacker access to the rest of the software or its environment. For example, database applications rarely need to run as the 

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:345:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:669:VIEW ID:1000 NATURE:ChildOf:CWE ID:669:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 184 185 186 187 533 538 657 662 691 692 693 695

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Invoking untrusted mobile code
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SEC06-J · **ENTRY NAME** Do not rely on the default automatic signature verification provided by URLClassLoader and java.util.jar
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP27 · **ENTRY NAME** Tainted input to environment

## Notes

::TYPE:Research Gap:NOTE:This is critical for mobile code, but it is likely to become more and more common as developers continue to adopt automated, network-based product distributions and upgrades. Software-as-a-Service (SaaS) might introduce additional subtleties. Common exploitation scenarios may include ad server compromises and bad upgrades.::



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
