---
name: cwe-319-cleartext-transmission-of-sensitive-information
description: "CWE-319 — Cleartext Transmission of Sensitive Information. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-319 — Cleartext Transmission of Sensitive Information

**ID:** CWE-319  ·  **Category:** cwe  ·  **Tags:** cwe, base, cleartext, transmission, sensitive, information

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product transmits sensitive or security-critical data in cleartext in a communication channel that can be sniffed by unauthorized actors.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Go · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Cloud Computing · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Mobile · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** ICS/OT · **TECHNOLOGY PREVALENCE** Often
- **TECHNOLOGY CLASS** System on Chip · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Test/Debug Hardware · **TECHNOLOGY PREVALENCE** Often

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** OMISSION: This weakness is caused by missing a security tactic during the architecture and design phase.
- **PHASE** Architecture and Design · **NOTE** For hardware, this may be introduced when design does not plan for an attacker having physical access while a legitimate user is remotely operating the device.
- **PHASE** Operation
- **PHASE** System Configuration

## Detection methods

- **METHOD** Black Box · **DESCRIPTION** Use monitoring tools that examine the software's process as it interacts with the operating system and the network. This technique is useful in cases when source code is unavailable, if the software was not developed by you, or if you want to verify that the build phase did not introduce any new weaknesses. Examples include debuggers that directly attach to the running process; system-call tracing utilities such as truss (Solaris) and strace (Linux); system activity monitors such as FileMon, RegMon, Process Monitor, and other Sysinternals utilities (Windows); and sniffers and protocol analyzers that monitor network traffic. Attach the monitor to the process, trigger the feature that sends the data, and look for the presence or absence of common cryptographic functions in the call tree. Monitor the network and determine if the data packets contain readable commands. Tools exist for detecting if certain encodings are in use. If the traffic contains high entropy, this might indicate the usage of encryption.
- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis, commonly referred to as Static Application Security Tes

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Integrity · **SCOPE** Confidentiality · **IMPACT** Read Application Data · **IMPACT** Modify Files or Directories · **NOTE** Anyone can read the information by gaining access to the channel being used for communication. Many communication channels can be sniffed (monitored) by adversaries during data transmission. For example, in networking, packets can traverse many intermediary nodes from the source to the destination, whether across the internet, an internal network, the cloud, etc. Some actors might have privileged access to a network interface or any link along the channel, such as a router, but they might not be authorized to collect the underlying data. As a result, network traffic could be sniffed by adversaries, spilling security-critical data.
- **SCOPE** Integrity · **SCOPE** Confidentiality · **IMPACT** Read Application Data · **IMPACT** Modify Files or Directories · **IMPACT** Other · **NOTE** When full communications are recorded or logged, such as with a packet dump, an adversary could attempt to obtain the dump long after the transmission has occurred and try to sniff the cleartext from the recorded communications in the dump itself. Even if the informat

### Observed examples

- **REFERENCE** CVE-2022-29519 · **DESCRIPTION** Programmable Logic Controller (PLC) sends sensitive information in plaintext, including passwords and session tokens. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-29519
- **REFERENCE** CVE-2022-30312 · **DESCRIPTION** Building Controller uses a protocol that transmits authentication credentials in plaintext. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-30312
- **REFERENCE** CVE-2022-31204 · **DESCRIPTION** Programmable Logic Controller (PLC) sends password in plaintext. · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-31204
- **REFERENCE** CVE-2002-1949 · **DESCRIPTION** Passwords transmitted in cleartext. · **LINK** https://www.cve.org/CVERecord?id=CVE-2002-1949
- **REFERENCE** CVE-2008-4122 · **DESCRIPTION** Chain: Use of HTTPS cookie without secure flag causes it to be transmitted across unencrypted HTTP. · **LINK** 

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Before transmitting, encrypt the data using reliable, confidentiality-protecting cryptographic protocols.
- **PHASE** Implementation · **DESCRIPTION** When using web applications with SSL, use SSL for the entire session from login to logout, not just for the initial login page.
- **PHASE** Implementation · **DESCRIPTION** When designing hardware platforms, ensure that approved encryption algorithms (such as those recommended by NIST) protect paths from security critical data to trusted user applications.
- **PHASE** Testing · **DESCRIPTION** Use tools and techniques that require manual (human) analysis, such as penetration testing, threat modeling, and interactive tools that allow the tester to record and modify an active session. These may be more effective than strictly automated techniques. This is especially the case with weaknesses that are related to design and business rules.
- **PHASE** Operation · **DESCRIPTION** Configure servers to use encrypted channels for communication, which may include SSL or other secure protocols.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:311:VIEW ID:1000:ORDINAL:Primary NATURE:ChildOf:CWE ID:311:VIEW ID:1003:ORDINAL:Primary

**Related attack patterns (CAPEC):** 102 117 383 477 65

**Taxonomy mappings**

- **TAXONOMY NAME** PLOVER · **ENTRY NAME** Plaintext Transmission of Sensitive Information
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SEC06-J · **ENTRY NAME** Do not rely on the default automatic signature verification provided by URLClassLoader and java.util.jar
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SER02-J · **ENTRY NAME** Sign then seal sensitive objects before sending them outside a trust boundary
- **TAXONOMY NAME** Software Fault Patterns · **ENTRY ID** SFP23 · **ENTRY NAME** Exposed Data


## Notes

::TYPE:Other:NOTE:Applicable communication channels are not limited to software products. Applicable channels include hardware-specific technologies such as internal hardware networks and external debug channels, supporting remote JTAG debugging. When mitigations are not applied to combat adversaries within the product's threat model, this weakness significantly lowers the difficulty of exploitation by such adversaries.::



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
