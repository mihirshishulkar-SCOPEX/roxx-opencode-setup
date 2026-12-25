---
name: wstg-wasm-04-webassembly-memory-corruption
description: "OWASP WSTG test WSTG-WASM-04 — WebAssembly Memory Corruption. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-WASM-04 — WebAssembly Memory Corruption

**ID:** WSTG-WASM-04  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, webassembly, testing

> OWASP Web Security Testing Guide (v4.2) · category: WebAssembly_Testing

## Summary

WebAssembly (Wasm) isolates executable bytecode and the hardware call stack from the module's addressable linear memory (`WebAssembly.Memory`). While this prevents attackers from injecting executable shellcode or overwriting hardware return addresses, modules compiled from memory-unsafe languages (such as C and C++) manage their own internal memory layout (including an unmanaged shadow stack and dynamic heap) within a flat, contiguous byte array.

Standard operating system mitigations, such as Address Space Layout Randomization (ASLR), per-function stack canaries, and read-only page permissions (`.rodata` protection), are absent within standard WebAssembly linear memory. Every allocated page within `WebAssembly.Memory` is readable and writable by default, and runtime bounds checks only trigger a trap (`RuntimeError: memory access out of bounds`) when an access exceeds the outer boundary of all allocated 64 KiB pages.

Consequently, spatial and temporal memory safety vulnerabilities allow attackers to silently corrupt adjacent data structures inside linear memory without crashing the module. Depending on the application architecture, linear memory corruption can lead to:

- Bypassing authentication or business logic by overwriting adjacent stack variables or heap chunks.
- Escalating buffer overflows into Cross-Site Scripting (XSS) or Remote Code Execution (RCE) by corrupting strings passed to JavaScript (JS) sinks or inline execution macros.
- Hijacking internal module control flow by corrupting function table indices consumed by `call_indirect` instructions.
- Reading or writing arbitrary linear memory locations via format string vulnerabilities or integer truncation across the JS/Wasm boundary.
- Corrupting writable global state (`.data` and `.bss`) by overflowing the unmanaged shadow stack through attacker-controlled recursion depth or oversized stack frames without trapping.

## Test Objectives

- Exploit stack buffer overflows to overwrite adjacent variables, authorization flags, or command buffers in linear memory.
- Trigger shadow-stack exhaustion via deep recursion or oversized stack frames to overwrite global (`.data` and `.bss`) state.
- Corrupt static `.data` segments or stack buffers passed to JavaScript sinks and inline macros (such as `EM_ASM`) to achieve XSS or host code execution.
- Subvert internal module control flow by overwriting function pointers (`__indirect_function_table` indices) used in `call_indirect` dispatches.
- Exploit heap Use-After-Free (UAF) and double-free conditions to overwrite the contents of freed-and-reallocated chunks and subvert authentication or state checks.
- Trigger format string vulnerabilities and 32-bit integer truncations across the JS/Wasm boundary to bypass host validation and achieve arbitrary memory reads or writes.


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
