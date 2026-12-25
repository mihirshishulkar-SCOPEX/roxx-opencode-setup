---
name: cwe-1300-improper-protection-of-physical-side-channels
description: "CWE-1300 — Improper Protection of Physical Side Channels. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1300 — Improper Protection of Physical Side Channels

**ID:** CWE-1300  ·  **Category:** cwe  ·  **Tags:** cwe, base, protection, physical, side, channels

**Abstraction:** Base · **Status:** Stable · **Category:** CWE Weakness

## What it is

The device does not contain sufficient protection mechanisms to prevent physical side channels from exposing sensitive information due to patterns in physically observable phenomena such as variations in power consumption, electromagnetic emissions (EME), or acoustic emissions.

### Extended description

Physical side channels have been well-studied for decades in the context of breaking implementations of cryptographic algorithms or other attacks against security features. These side channels may be easily observed by an adversary with physical access to the device, or using a tool that is in close proximity. If the adversary can monitor hardware operation and correlate its data processing with power, EME, and acoustic measurements, the adversary might be able to recover of secret keys and data.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined

**Modes of introduction**

- **PHASE** Implementation

**Functional areas**

- Power

## Detection methods

- **METHOD** Manual Analysis · **DESCRIPTION** Perform a set of leakage detection tests such as the procedure outlined in the Test Vector Leakage Assessment (TVLA) test requirements for AES [REF-1230]. TVLA is the basis for the ISO standard 17825 [REF-1229]. A separate methodology is provided by [REF-1228]. Note that sole reliance on this method might not yield expected results [REF-1239] [REF-1240]. · **EFFECTIVENESS** Moderate
- **METHOD** Manual Analysis · **DESCRIPTION** Post-silicon, perform full side-channel attacks (penetration testing) covering as many known leakage models as possible against test code. · **EFFECTIVENESS** Moderate
- **METHOD** Manual Analysis · **DESCRIPTION** Pre-silicon - while the aforementioned TVLA methods can be performed post-silicon, models of device power consumption or other physical emanations can be built from information present at various stages of the hardware design process before fabrication. TVLA or known side-channel attacks can be applied to these simulated traces and countermeasures applied before tape-out. Academic research in this field includes [REF-1231] [REF-1232] [REF-1233]. · **EFFECTIVENESS** Moderate

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Confidentiality · **IMPACT** Read Memory · **IMPACT** Read Application Data · **NOTE** An adversary could monitor and measure physical phenomena to detect patterns and make inferences, even if it is not possible to extract the information in the digital domain.

### Observed examples

- **REFERENCE** CVE-2022-35888 · **DESCRIPTION** Power side-channels leak secret information from processor · **LINK** https://www.cve.org/CVERecord?id=CVE-2022-35888
- **REFERENCE** CVE-2021-3011 · **DESCRIPTION** electromagnetic-wave side-channel in security-related microcontrollers allows extraction of private key · **LINK** https://www.cve.org/CVERecord?id=CVE-2021-3011
- **REFERENCE** CVE-2019-14353 · **DESCRIPTION** Crypto hardware wallet's power consumption relates to total number of pixels illuminated, creating a side channel in the USB connection that allows attackers to determine secrets displayed such as PIN numbers and passwords · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-14353
- **REFERENCE** CVE-2020-27211 · **DESCRIPTION** Chain: microcontroller system-on-chip uses a register value stored in flash to set product protection state on the memory bus, but it does not 

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Apply blinding or masking techniques to implementations of cryptographic algorithms.
- **PHASE** Implementation · **DESCRIPTION** Add shielding or tamper-resistant protections to the device to increase the difficulty of obtaining measurements of the side-channel.

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:203:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 189 699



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
