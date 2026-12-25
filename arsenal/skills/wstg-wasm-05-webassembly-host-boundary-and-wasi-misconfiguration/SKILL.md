---
name: wstg-wasm-05-webassembly-host-boundary-and-wasi-misconfiguration
description: "OWASP WSTG test WSTG-WASM-05 — WebAssembly Host Boundary and WASI Misconfigurations. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-WASM-05 — WebAssembly Host Boundary and WASI Misconfigurations

**ID:** WSTG-WASM-05  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, webassembly, testing

> OWASP Web Security Testing Guide (v4.2) · category: WebAssembly_Testing

## Summary

WebAssembly (Wasm) enforces a deny-by-default sandbox: a module cannot access the Document Object Model (DOM), network, filesystem, or operating system unless the host explicitly supplies those capabilities through imported functions. This design protects the host from direct unauthorized execution, but it shifts the security boundary to the host-guest interface.

Even when a Wasm module is compiled from a memory-safe language such as Rust or Go, misconfigurations at the host boundary or within server-side WebAssembly System Interface (WASI) runtimes (such as Wasmtime, Wasmer, WasmEdge, or edge compute platforms) can introduce severe vulnerabilities. Common failure modes include:

- Exposing overly permissive JavaScript (JS) or host Application Programming Interfaces (APIs) through the module's `importObject`.
- Weakening browser Content Security Policy (CSP) headers with `'unsafe-eval'` instead of `'wasm-unsafe-eval'` to allow Wasm compilation.
- Treating data returned from a Wasm module as trusted and passing it into unsanitized DOM sinks, database queries, or shell commands.
- Granting broad WASI filesystem, environment variable, or network capabilities to untrusted or multi-tenant Wasm workloads.
- Reusing a single `WebAssembly.Instance` across multiple users or requests without resetting linear memory and global state, leading to cross-tenant data leakage.

This test case focuses on auditing the host-guest trust boundary in browser, Node.js, and server-side/edge WASI deployments.

## Test Objectives

- Enumerate all host imports and WASI capabilities granted to a Wasm module and identify overly permissive bindings.
- Audit browser Content Security Policy (CSP) headers to verify that Wasm execution does not rely on `'unsafe-eval'` or overly broad source allowlists.
- Test whether attacker-controlled data crossing the JS/Wasm boundary or Foreign Function Interface (FFI) glue code triggers Cross-Site Scripting (XSS), prototype pollution, or host command injection.
- Verify that WASI filesystem mounts enforce least-privilege directory scoping, read-only permissions where appropriate, and symlink restrictions.
- Check for leaked host environment variables and unrestricted outbound networking leading to Server-Side Request Forgery (SSRF) in WASI workloads.
- Test server-side and edge Wasm deployments for state and memory leakage across reused instances.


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
