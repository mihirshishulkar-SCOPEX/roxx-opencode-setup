---
name: cwe-1314-missing-write-protection-for-parametric-data-values
description: "CWE-1314 — Missing Write Protection for Parametric Data Values. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1314 — Missing Write Protection for Parametric Data Values

**ID:** CWE-1314  ·  **Category:** cwe  ·  **Tags:** cwe, base, write, protection, parametric, data, values

**Abstraction:** Base · **Status:** Draft · **Category:** CWE Weakness

## What it is

The device does not write-protect the parametric data values for sensors that scale the sensor value, allowing untrusted software to manipulate the apparent result and potentially damage hardware or cause operational failure.

### Extended description

The limit values are generally programmed in standard units for the type of value being read. However, the hardware-sensor blocks may report the settings in different units depending upon sensor design and operation. The raw sensor output value is converted to the desired units using a scale conversion based on the parametric data programmed into the sensor. The final converted value is then compared with the previously programmed limits. While the limit values are usually protected, the sensor parametric data values may not be. By changing the parametric data, safe operational limits may be bypassed.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **OPERATING SYSTEM CLASS** Not OS-Specific · **OPERATING SYSTEM PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Sensor Hardware · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Various sensors are used by hardware to detect any devices operating outside of the design limits. The threshold limit values are set by hardware fuses or trusted software such as the BIOS. These limits may be related to thermal, power, voltage, current, and frequency. Hardware mechanisms may be used to protect against alteration of the threshold limit values by untrusted software.

**Modes of introduction**

- **PHASE** Architecture and Design · **NOTE** The lack of a requirement to protect parametric values may contribute to this weakness.
- **PHASE** Implementation · **NOTE** The lack of parametric value protection may be a cause of this weakness.

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** Quality Degradation · **IMPACT** DoS: Resource Consumption (Other) · **IMPACT** DoS: Crash, Exit, or Restart · **LIKELIHOOD** High · **NOTE** Sensor value manipulation, particularly thermal or power, may allow physical damage to occur or disabling of the device by a false fault shutdown causing a Denial-Of-Service.

### Observed examples

- **REFERENCE** CVE-2017-8252 · **DESCRIPTION** Kernel can inject faults in computations during the execution of TrustZone leading to information disclosure in Snapdragon Auto, Snapdragon Compute, Snapdragon Connectivity, Snapdragon Consumer Electronics Connectivity, Snapdragon Consumer IOT, Snapdragon Industrial IOT, Snapdragon IoT, Snapdragon Mobile, Snapdragon Voice and Music, Snapdragon Wearables, Snapdragon Wired Infrastructure and Networking. · **LINK** https://www.cve.org/CVERecord?id=CVE-2017-8252

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Access controls for sensor blocks should ensure that only trusted software is allowed to change threshold limits and sensor parametric data. · **EFFECTIVENESS** High

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:862:VIEW ID:1000:ORDINAL:Primary NATURE:PeerOf:CWE ID:1299:VIEW ID:1194:ORDINAL:Primary

**Related attack patterns (CAPEC):** 1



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
