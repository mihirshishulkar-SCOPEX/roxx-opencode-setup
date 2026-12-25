---
name: wstg-19-appendix-c-suggested-reading-c-suggested-reading
description: "OWASP WSTG test WSTG-19-APPENDIX-C-SUGGESTED-READING — C. Suggested Reading. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-19-APPENDIX-C-SUGGESTED-READING — C. Suggested Reading

**ID:** WSTG-19-APPENDIX-C-SUGGESTED-READING  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, appendix

> OWASP Web Security Testing Guide (v4.2) · category: Appendix

## Whitepapers

- [The Economic Impacts of Inadequate Infrastructure for Software Testing](https://www.nist.gov/system/files/documents/director/planning/report02-3.pdf)
- [NIST Publications](https://csrc.nist.gov/publications/sp)
- [Fundamental Practices for Secure Software Development](https://safecode.org/wp-content/uploads/2018/03/SAFECode_Fundamental_Practices_for_Secure_Software_Development_March_2018.pdf)
- [OWASP Developer Guide](https://owasp.org/www-project-developer-guide/)

## Books

- Web Application Security: Exploitation and Countermeasures for Modern Web Applications, 2nd Edition, by Andrew Hoffman, published by O’Reilly, ISBN 9781098143930 (2024)
- Hacking APIs: Breaking Web Application Programming Interfaces, by Corey Ball, published by No Starch Press, ISBN 9781718502444 (2022)
- Bug Bounty Bootcamp: The Guide to Finding and Reporting Web Vulnerabilities, by Vickie Li, published by No Starch Press, ISBN 9781718501546 (2021)
- Alice and Bob Learn Application Security, by Tanya Janca, published by Wiley, ISBN 9781119687351 (2020)
- Real-World Bug Hunting: A Field Guide to Web Hacking, by Peter Yaworski, published by No Starch Press, ISBN 9781593278618 (2019)
- The Web Application Hacker's Handbook: Finding and Exploiting Security Flaws, 2nd Edition, by Dafydd Stuttard and Marcus Pinto, ISBN 9781118026472 (2011). For more current material, see the free [PortSwigger Web Security Academy](https://portswigger.net/web-security).
- The Tangled Web: A Guide to Securing Modern Web Applications, by Michal Zalewski, published by No Starch Press, ISBN 1593273886 (2011)
- Hacking Exposed: Web Applications 3, by Joel Scambray, Vincent Liu, and Caleb Sima, published by McGraw-Hill Osborne Media, ISBN 9780071740647 (2010)
- Secure Programming HOWTO, by David Wheeler (2015)
    - [Online version](https://dwheeler.com/secure-programs/Secure-Programs-HOWTO/index.html)
- The Art of Software Security Testing: Identifying Software Security Flaws, by Chris Wysopal, Lucas Nelson, Dino Dai Zovi, and Elfriede Dustin, published by Addison-Wesley, ISBN 0321304861 (2006)
- Software Security: Building Security In, by Gary McGraw, published by Addison-Wesley Professional, ISBN 0321356705 (2006)
- Building Secure Software: How to Avoid Security Problems the Right Way, by Gary McGraw and John Viega, published by Addison-Wesley, ISBN 020172152X (2002)
- Web Security Testing Cookbook: Systematic Techniques to Find Problems Fast, by Paco Hope and Ben Walther, published by O’Reilly, ISBN 0596514832 (2008)
- Writing Secure Code, by Michael Howard and David LeBlanc, published by Microsoft Press, ISBN 0735617228 (2004)
- Secure Coding: Principles and Practices, by Mark Graff and Kenneth R. Van Wyk, published by O’Reilly, ISBN 0596002424 (2003)

## Tutorials

- [PortSwigger Web Security Academy](https://portswigger.net/web-security) - Free, regularly updated lessons and labs for most of the vulnerability classes in this guide.
- [Practical sqlmap Guide by HackITA](https://en.hackita.it/articoli/sqlmap/) - A hands-on guide covering request handling, injection techniques, database enumeration, data extraction, tamper scripts, troubleshooting, and a local lab.

## Useful Sites

- [CERT Secure Coding Standards](https://cmu-sei.github.io/secure-coding-standards/)
- [SANS Internet Storm Center (ISC)](https://isc.sans.edu/)
- [The Open Worldwide Application Security Project (OWASP)](https://owasp.org)
- [OWASP Cheat Sheet Series](https://cheatsheetseries.owasp.org/)

### OWASP AI and GenAI Security Resources

- [OWASP GenAI Red Teaming Guide](https://genai.owasp.org/resource/genai-red-teaming-guide/)
- [OWASP AI Exchange](https://owaspai.org/)

### OWASP Standards and Reference Frameworks

- [OWASP Open Common Requirements Enumeration (OpenCRE)](https://www.opencre.org/)

### General Security Resources

- [Pentestmonkey - Pen Testing Cheat Sheets](https://pentestmonkey.net/cheat-sheet)
- [Secure Coding Guidelines for .NET](https://learn.microsoft.com/en-us/dotnet/standard/security/secure-coding-guidelines)
- [Secure Coding Guidelines for Java SE](https://www.oracle.com/java/technologies/javase/seccodeguide.html)
- [System Administration, Networking, and Security Institute (SANS)](https://www.sans.org)

## Deliberately Insecure Web Applications

- [OWASP Vulnerable Web Applications Directory Project](https://owasp.org/www-project-vulnerable-web-applications-directory/)
- [OWASP Juice Shop](https://owasp-juice.shop)
- [OWASP WebGoat](https://owasp.org/www-project-webgoat/)
- [Damn Vulnerable Web App](https://github.com/digininja/DVWA)
- [Xtreme Vulnerable Web Application](https://github.com/s4n7h0/xvwa)
- [Mutillidae](https://www.irongeek.com/i.php?page=mutillidae/mutillidae-deliberately-vulnerable-php-owasp-top-10)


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
