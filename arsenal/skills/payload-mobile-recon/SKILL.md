---
name: payload-mobile-recon
description: "Mobile App Recon & Static Analysis Playbook — ready payload playbook (encodings, WAF bypasses, context tricks). Use when probing for Mobile App Recon & Static Analysis Playbook and verifying injection points."
---

# Mobile App Recon & Static Analysis Playbook

**ID:** PAYLOAD-mobile-recon  ·  **Category:** payload  ·  **Tags:** payload, mobile, android, ios, recon

**Tags:** mobile, android, ios, recon

**Android**: `apktool d app.apk`, `jadx-gui`, `apksigner verify`, `aapt dump badging`, `unzip` for assets; look for hardcoded keys, endpoints, Firebase URLs, API keys, exported components (`AndroidManifest.xml`), deep links, WebView settings, network security config, `apk` source strings.

**iOS**: unzip IPA, `class-dump`, `strings`, `otool`, Info.plist, entitlements, embedded frameworks; check ATS config, URL schemes, keychain access groups.

**Dynamic (lab device)**: Burp/mitmproxy interception with system cert, Frida SSL pinning bypass, objection, root/jailbreak detection bypass, `adb shell` data inspection (`shared_prefs`, databases), logs.

**Backend impact:** often mobile APIs are weaker — hidden endpoints, old versions, weak auth tokens, IDOR, debug flags enabled only in mobile builds.

**Rules:** only test apps you're authorized on; use test accounts and lab devices.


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
