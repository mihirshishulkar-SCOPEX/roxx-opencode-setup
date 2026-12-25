---
name: wstg-wasm-06-webassembly-resource-exhaustion-and-concurrency
description: "OWASP WSTG test WSTG-WASM-06 — WebAssembly Resource Exhaustion and Concurrency. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-WASM-06 — WebAssembly Resource Exhaustion and Concurrency

**ID:** WSTG-WASM-06  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, webassembly, testing

> OWASP Web Security Testing Guide (v4.2) · category: WebAssembly_Testing

## Summary

WebAssembly (Wasm) executes at near-native speed inside browsers, Node.js, and server-side or edge WebAssembly System Interface (WASI) runtimes. While the Wasm sandbox restricts unauthorized host access, it does not automatically enforce Central Processing Unit (CPU) time quotas, compilation budgets, or strict memory ceilings unless the host explicitly configures them. Furthermore, multi-threaded Wasm workloads built with the WebAssembly threads proposal share a single linear memory buffer (`SharedArrayBuffer`) across workers, introducing concurrency hazards that do not exist in single-threaded modules.

Weak resource governance and unsafe concurrency patterns in Wasm deployments can lead to:

- Denial of Service (DoS) by freezing the browser main thread or exhausting server-side worker pools through unbounded loops or recursive execution.
- Out-of-Memory (OOM) crashes and noisy-neighbor degradation when modules allocate excessive linear memory via `memory.grow` without host-enforced page ceilings.
- Excessive CPU and memory consumption during Just-In-Time (JIT) or Ahead-Of-Time (AOT) compilation when applications accept untrusted `.wasm` modules or plugins.
- Time-of-Check to Time-of-Use (TOCTOU) race conditions, data corruption, and thread deadlocks when multiple threads read, mutate, or wait on shared linear memory without proper synchronization.
- Overly permissive cross-origin resource exposure when applications enable Cross-Origin Opener Policy (COOP) and Cross-Origin Embedder Policy (COEP) headers to unlock `SharedArrayBuffer`.

This test case provides a methodology for testing resource limits, compilation resilience, shared-memory concurrency, and cross-origin isolation configurations.

## Test Objectives

- Verify whether linear memory and table growth (`memory.grow`, `table.grow`) are bounded by explicit maximum limits and host resource caps.
- Test whether long-running loops or algorithmic complexity in Wasm exports can starve browser threads or server-side runtimes lacking fuel metering or epoch interruption.
- Assess platforms that compile user-supplied Wasm modules for compilation-time and memory-usage exhaustion (compilation bombs).
- Identify TOCTOU race conditions, unsynchronized shared-state mutations, and unbounded wait deadlocks in multi-threaded modules using `SharedArrayBuffer`.
- Audit `COOP`, `COEP`, and Cross-Origin Resource Policy (CORP) headers deployed to enable Wasm threads for unintended cross-origin exposure.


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
