---
name: wstg-19-appendix-g-penetration-testing-method-g-penetration-test
description: "OWASP WSTG test WSTG-19-APPENDIX-G-PENETRATION-TESTING-METHOD — G. Penetration Testing Methodologies. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-19-APPENDIX-G-PENETRATION-TESTING-METHOD — G. Penetration Testing Methodologies

**ID:** WSTG-19-APPENDIX-G-PENETRATION-TESTING-METHOD  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, appendix

> OWASP Web Security Testing Guide (v4.2) · category: Appendix

## Summary

- [OWASP Testing Guides](#owasp-testing-guides)
- [PCI Penetration Testing Guide](#pci-penetration-testing-guide)
- [Penetration Testing Framework](#penetration-testing-framework)
- [Technical Guide to Information Security Testing and Assessment](#technical-guide-to-information-security-testing-and-assessment)
- [Open Source Security Testing Methodology Manual](#open-source-security-testing-methodology-manual)
- [Adversary Emulation and MITRE ATT&CK](#adversary-emulation-and-mitre-attck)

## OWASP Testing Guides

The OWASP project maintains testing guides for different application types:

- [OWASP Web Security Testing Guide](https://wstg.owasp.org/): web applications and web services
- [OWASP Mobile Security Testing Guide](https://mas.owasp.org/): iOS and Android applications
- [OWASP Firmware Security Testing Methodology](https://github.com/scriptingxss/owasp-fstm): embedded systems and firmware
- [OWASP AI Testing Guide](https://owasp.org/projects/ai-testing-guide): AI and Large Language Model (LLM) applications

## PCI Penetration Testing Guide

[PCI DSS Requirement 11.3](https://www.pcisecuritystandards.org/documents/Penetration-Testing-Guidance-v1_1.pdf) mandates penetration testing for organizations handling payment card data. The PCI guidance covers:

- Penetration testing components and qualifications
- Industry-accepted testing methodologies
- Coverage for cardholder data environments (CDE) and critical systems
- External and internal testing requirements
- Application-layer and network-layer testing
- Scope validation and testing procedures

## Penetration Testing Framework

The Penetration Testing Framework (PTF) was a comprehensive resource for hands-on penetration testing, but the project is no longer actively maintained. For historical reference, it categorized penetration testing activities across network footprinting, discovery, enumeration, vulnerability assessment, and specialized testing areas (wireless, VoIP, physical security). Modern practitioners should refer to the active frameworks listed above (NIST 800-115, OSSTMM) and the OWASP Testing Guides for current guidance.

## Technical Guide to Information Security Testing and Assessment

[NIST SP 800-115](https://csrc.nist.gov/publications/detail/sp/800-115/final) provides a technical reference for security testing and assessment, covering:

- Review Techniques (document review, code review, security testing)
- Target Identification and Analysis Techniques (active and passive reconnaissance)
- Target Vulnerability Validation Techniques (dynamic and static analysis)
- Security Assessment Planning and Execution
- Post-Testing Activities (analysis and reporting)

The related [NIST SP 800-218 (Secure Software Development Framework)](https://csrc.nist.gov/publications/detail/sp/800-218/final) provides broader guidance on secure development practices across the SDLC.

## Open Source Security Testing Methodology Manual

[OSSTMM](https://www.isecom.org/OSSTMM.3.pdf) is a comprehensive methodology for testing operational security across physical locations, workflows, and technical systems. It covers:

- Security Analysis and Risk Assessment
- Human Security Testing (social engineering, awareness)
- Physical Security Testing
- Wireless and Telecommunications Security Testing
- Data Networks Security Testing
- Compliance and Audit Procedures
- Reporting via the STAR (Security Test Audit Report) framework

OSSTMM is often used as a reference for compliance testing and operational risk assessment, complementing technical vulnerability testing.

## Adversary Emulation and MITRE ATT&CK

In addition to structured penetration testing methodologies, adversary-emulation exercises frame testing around real attack techniques and tactics. [MITRE ATT&CK](https://attack.mitre.org/) is a globally accessible knowledge base of adversary tactics and techniques derived from real-world observation. Security teams and red teams increasingly use ATT&CK to:

- Structure penetration testing engagements around realistic attack paths
- Prioritize threat modeling and defense investments
- Design detection engineering and threat hunting procedures

ATT&CK complements the traditional penetration testing methodologies listed above by providing a common taxonomy and an adversary-focused perspective rather than a phase-based or tool-focused one.

## References

- [MITRE ATT&CK](https://attack.mitre.org/)
- [HIPAA Security Testing Guidance](https://www.hhs.gov/hipaa/for-professionals/security/guidance/cybersecurity/index.html)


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
