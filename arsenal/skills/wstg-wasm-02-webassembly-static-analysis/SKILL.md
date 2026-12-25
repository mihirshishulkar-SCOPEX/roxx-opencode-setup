---
name: wstg-wasm-02-webassembly-static-analysis
description: "OWASP WSTG test WSTG-WASM-02 — WebAssembly Static Analysis. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-WASM-02 — WebAssembly Static Analysis

**ID:** WSTG-WASM-02  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, webassembly, testing

> OWASP Web Security Testing Guide (v4.2) · category: WebAssembly_Testing

## Summary

Static analysis examines a WebAssembly (Wasm) module without executing it. A Wasm binary has a defined structure made up of standard sections, including types, imports, functions, tables, memory, globals, exports, elements, code, and data. Tooling can display these sections, convert the binary to the WebAssembly text format (WAT), or produce a higher-level representation to help you understand the module.

This test case focuses on identifying the module's structure and obtaining useful representations of its contents. It covers inspecting standard and custom sections, mapping the module interface, extracting embedded data, and analyzing retained metadata. While most current browser modules use the core WebAssembly specification, the WebAssembly Component Model is emerging to provide richer interoperability, which may require newer tooling to parse effectively.

This test also describes an optional, controlled client-side modification that helps validate observations about security-sensitive decisions identified during static inspection. It is a limited behavioral check, not proof that a server-side control is absent. Any security finding should be confirmed and reported under the relevant vulnerability-focused test case.

## Test Objectives

- Identify the module format and enumerate its sections.
- Inspect imports, exports, types, functions, tables, memory, globals, element segments, code, and data.
- Convert the binary into readable representations such as WAT, pseudo-code, disassembly, or JavaScript.
- Map data-segment offsets and inspect retained debug or compiler metadata in depth.
- Use a controlled modification of a test copy to check whether a security-sensitive decision appears to be enforced only in client-side code.


> (excerpt — see OWASP WSTG for the full chapter)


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
