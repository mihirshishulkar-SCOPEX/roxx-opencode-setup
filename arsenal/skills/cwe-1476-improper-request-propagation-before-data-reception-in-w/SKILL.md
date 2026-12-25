---
name: cwe-1476-improper-request-propagation-before-data-reception-in-w
description: "CWE-1476 — Improper Request Propagation before Data Reception in Write Transactions in a Bus Architecture. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-1476 — Improper Request Propagation before Data Reception in Write Transactions in a Bus Architecture

**ID:** CWE-1476  ·  **Category:** cwe  ·  **Tags:** cwe, base, request, propagation, before, data, reception, write

**Abstraction:** Base · **Status:** Incomplete · **Category:** CWE Weakness

## What it is

The product uses a multi-manager shared bus architecture with an on-chip interconnect that speculatively propagates a request for a write transaction, but it does not ensure that the remaining steps required by the manager module to complete the request are fulfilled in a timely manner.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **ARCHITECTURE NAME** ARM · **ARCHITECTURE PREVALENCE** Undetermined
- **ARCHITECTURE CLASS** Not Architecture-Specific · **ARCHITECTURE PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Bus/Interface Hardware · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** Communication Hardware · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** System on Chip · **TECHNOLOGY PREVALENCE** Undetermined

**Background**

- Some products may use an architecture with a shared bus that is accessible by multiple devices, in which these devices can issue requests that utilize the shared bus. There may be an on-chip interconnect based on a protocol that manages the devices' requests to the bus and enforces the ordering of requests and data. When a device makes a request, the bus might indefinitely lock the write access to a shared output link until the initiating device finishes its transaction. If the initiating device does not finish the transaction quickly enough, this can prevent other devices from using the bus, causing a denial of service. A manager module is a hardware component that initiates transactions on the interconnect, such as a processor, DMA engine, or hardware accelerator.

**Modes of introduction**

- PHASE
- **NOTE** This occurs if the on-chip communication interconnect is based on a multi-channel on-chip communication standard assuming cooperative behavior among the manager modules AND an unsafe switching methodology (e.g., cut-through) is in use. Some switching methodologies may be susceptible to this weakness in modern on-chip multi-channel communication standards, such as the cut-through switching policy, a switching methodology for high performance commonly implemented at the interconnect level. In cut-through, a request is propagated independently on the receipt at the interconnect level of the corresponding data. If the manager module issuing a write request delays the provisioning of the corresponding data, the other manager modules experience delays in accessing the bus. Such delays are capable of generating denial of service.

## Detection methods

- **METHOD** Architecture or Design Review · **DESCRIPTION** Instances of this issue can be detected by manual review of the switching policy implemented in the interconnect and the deployed on-chip communication standard. · **EFFECTIVENESS** Opportunistic
- **METHOD** Formal Verification · **DESCRIPTION** Instances of this issue can be found in manager modules by using property-based verification specifically targeting the detection of stalls propagated to the shared resources [REF-1588]. · **EFFECTIVENESS** High
- **METHOD** Simulation / Emulation · **DESCRIPTION** Instances of this issue can be found in simulation by synthetically generating stalls at the input of the interconnect and evaluating if the interconnect propagates the stalls at the output or not. · **EFFECTIVENESS** Moderate

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Prevent Access · **LIKELIHOOD** High · **NOTE** The technical impact could include Memory-access delays, I/O access delays, deadline miss, etc. The attacker can leverage this weakness to generate unbounded delays and denial of service (DoS) in the access of shared resources. The system interconnect might be left in an inconsistent state, requiring a partial or full reset of the network, according to the implementation. The scenario may play out as follows. The interconnect receives a write request from a controller initiator (e.g., sending the header to the interconnect for writing N words of data, with N ranging from 1 to the maximum burst length allowed). The interconnect then speculatively propagates the request to the target peripheral through the shared bus before the corresponding data are received at the interconnect. Here, the word speculatively refers to the fact that the interconnect propagates the request, assuming that the controller will at some point provide the data, thus releasing the use of the bus. This speculatively reserves the bus to the manager transaction issuer, which is left free to delay its data provisioning phas

### Observed examples

- **REFERENCE** [REF-1586] · **DESCRIPTION** Certain commercial AXI interconnect IPs could allow a manager to cause bus stalls. · **LINK** https://ieeexplore.ieee.org/abstract/document/9114758

## Remediation

- PHASE
- **DESCRIPTION** SoC architects can use a switching methodology stopping stalls from being propagated to the interconnect, such as Cut-and-Forward [REF-1585][REF-1587] or Store-and-Forward. Alternatively, a monitoring and recovery module can be added between the interconnect and each manager module to detect stalls introduced by the module and restore a safe state in the interconnect after a stall has been detected [REF-1586]. · **EFFECTIVENESS** High

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:841:VIEW ID:1000:ORDINAL:Primary NATURE:Overlaps:CWE ID:1264:VIEW ID:1000:ORDINAL:Primary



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
