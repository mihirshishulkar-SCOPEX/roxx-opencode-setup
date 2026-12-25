---
name: wstg-wasm-01-webassembly-reconnaissance
description: "OWASP WSTG test WSTG-WASM-01 — WebAssembly Reconnaissance. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-WASM-01 — WebAssembly Reconnaissance

**ID:** WSTG-WASM-01  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, webassembly, testing

> OWASP Web Security Testing Guide (v4.2) · category: WebAssembly_Testing

## Summary

WebAssembly (Wasm) is a binary instruction format delivered to the browser as a compiled module. Because it is not human-readable at first glance, it is often treated as opaque and therefore safer than JavaScript. In practice, just like traditional desktop binaries, Wasm modules can be located, fingerprinted, and analyzed.

Reconnaissance is the first step in WebAssembly security testing. This phase focuses on locating Wasm modules within the web application, identifying the toolchain that produced them, checking for exposed debugging artifacts such as source maps, DWARF (Debugging With Attributed Record Formats), and the `name` section, and mapping the infrastructure attack surface (URLs, API endpoints, hosts) that the modules reveal.

This phase only collects information about the target. It deliberately stops before decompiling the code, reading its logic, or running the module under a debugger. Successfully gathering this intelligence provides the foundational map required for the subsequent testing phases.

This chapter focuses on browser-delivered Wasm modules. Reconnaissance of Wasm running outside the browser (WASI runtimes, edge or serverless platforms) differs, because modules are usually not served to the client and must be obtained through other means. See the [WebAssembly Testing Overview](00-WebAssembly_Testing_Overview.md) for the distinction.

## Test Objectives

- Find all WebAssembly modules loaded by the target application, including those not named `.wasm`, compressed, lazy-loaded, loaded through `fetch`, and manual instantiation, or embedded in JavaScript.
- Identify the compiler toolchain and source language (such as C/C++, Rust, Go, or .NET) from section metadata, imports, exports, and glue code.
- Detect exposed debugging artifacts: source maps, DWARF information, and the `name` custom section.
- Map the infrastructure attack surface by extracting embedded URLs, API endpoints, and internal hostnames or IP addresses.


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
