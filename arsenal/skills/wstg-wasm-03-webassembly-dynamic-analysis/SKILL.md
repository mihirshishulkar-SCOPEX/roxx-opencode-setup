---
name: wstg-wasm-03-webassembly-dynamic-analysis
description: "OWASP WSTG test WSTG-WASM-03 — WebAssembly Dynamic Analysis. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-WASM-03 — WebAssembly Dynamic Analysis

**ID:** WSTG-WASM-03  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, webassembly, testing

> OWASP Web Security Testing Guide (v4.2) · category: WebAssembly_Testing

## Summary

Dynamic analysis evaluates a WebAssembly (Wasm) module by executing it within its host runtime (primarily modern web browsers) and observing its behavior in real time. While static analysis maps declared interfaces and embedded data at rest, dynamic analysis examines runtime execution state, live linear memory mutations, cross-boundary data flows between JavaScript (JS) and Wasm, and client-side decision logic.

Because browser-based WebAssembly runs inside an isolated sandbox without direct access to the Document Object Model (DOM), network, or platform Application Programming Interfaces (APIs), it interacts with the application exclusively through imported host functions and exported module entry points. Modules compiled from C, C++, Rust, or Go usually exchange only numeric values (`i32`, `i64`, `f32`, `f64`) with the host. Higher-level data types, such as strings, arrays, JavaScript Object Notation (JSON) payloads, and cryptographic tokens, are passed across the boundary as numeric memory pointers (offsets) into the module's linear memory. Modules that use reference types (`externref`) or WebAssembly garbage collection (Wasm GC), such as Kotlin/Wasm or Dart builds, can also receive JavaScript values directly and keep objects outside linear memory.

This test case provides an operational methodology for:

- Intercepting the module lifecycle using pre-load script injection, fetch breakpoints, and automated ECMAScript 6 (ES6) boundary proxies.
- Resolving memory pointers passed to exported functions and extracting plaintext data directly from linear memory.
- Inspecting and altering live linear memory via native browser developer tools.
- Setting runtime instruction breakpoints on disassembled WebAssembly Text Format (WAT) representations.
- Interacting directly with exported functions from the browser console.

## Test Objectives

- Intercept the module loading pipeline (`WebAssembly.instantiate`, `WebAssembly.instantiateStreaming`, and `new WebAssembly.Instance`) to capture references to active instances and memory segments.
- Capture and log bidirectional function calls, arguments, memory pointers, and return values crossing the JS/Wasm boundary without violating runtime proxy invariants.
- Dereference numeric memory pointers to reconstruct strings, structures, and sensitive parameters exchanged between JavaScript and WebAssembly.
- Search, inspect, and monitor live linear memory (`WebAssembly.Memory`) for transient secrets, unencrypted credentials, and authorization states using native browser tooling.
- Debug executing modules at runtime using instruction-level breakpoints within disassembled WAT views.
- Test client-side business logic and validation routines by invoking exported functions with crafted inputs via the browser console.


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
