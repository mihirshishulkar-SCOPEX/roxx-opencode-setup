---
name: cwe-400-uncontrolled-resource-consumption
description: "CWE-400 — Uncontrolled Resource Consumption. Use this skill when hunting or testing this weakness: detection steps, exploitation angles, payloads, bypasses and chaining to P1 impact."
---

# CWE-400 — Uncontrolled Resource Consumption

**ID:** CWE-400  ·  **Category:** cwe  ·  **Tags:** cwe, class, uncontrolled, resource, consumption

**Abstraction:** Class · **Status:** Draft · **Category:** CWE Weakness

## What it is

The product does not properly control the allocation and maintenance of a limited resource.

## Where it shows up

**Applicable platforms**

- **LANGUAGE CLASS** Not Language-Specific · **LANGUAGE PREVALENCE** Undetermined
- **LANGUAGE NAME** Python · **LANGUAGE PREVALENCE** Undetermined
- **TECHNOLOGY CLASS** Not Technology-Specific · **TECHNOLOGY PREVALENCE** Undetermined
- **TECHNOLOGY NAME** AI/ML · **TECHNOLOGY PREVALENCE** Often

**Modes of introduction**

- **PHASE** Operation · **NOTE** The product could be operated in a system or environment with lower resource limits than expected, which might make it easier for attackers to consume all available resources.
- **PHASE** System Configuration · **NOTE** The product could be configured with lower resource limits than expected, which might make it easier for attackers to consume all available resources.
- **PHASE** Architecture and Design · **NOTE** The designer might not consider how to handle and throttle excessive resource requests, which typically requires careful planning to handle more gracefully than a crash or exit.
- **PHASE** Implementation · **NOTE** There are at least three distinct scenarios that can commonly lead to resource exhaustion: Lack of throttling for the number of allocated resources. Losing all references to a resource before reaching the shutdown stage. Not closing/

**Alternate terms**

- **TERM** Resource Exhaustion

## Detection methods

- **METHOD** Automated Static Analysis · **DESCRIPTION** Automated static analysis typically has limited utility in recognizing resource exhaustion problems, except for program-independent system resources such as files, sockets, and processes. For system resources, automated static analysis may be able to detect circumstances in which resources are not released after they have expired. Automated analysis of configuration files may be able to detect settings that do not specify a maximum value. Automated static analysis tools will not be appropriate for detecting exhaustion of custom resources, such as an intended security policy in which a bulletin board user is only allowed to make a limited number of posts per day. · **EFFECTIVENESS** Limited
- **METHOD** Automated Dynamic Analysis · **DESCRIPTION** Certain automated dynamic analysis techniques may be effective in spotting resource exhaustion problems, especially with resources such as processes, memory, and connections. The technique may involve generating a large number of requests to the product within a short time frame. · **EFFECTIVENESS** Moderate
- **METHOD** Fuzzing · **DESCRIPTION** While fuzzing is typically geared tow

## Test checklist

- [ ] Locate every entry point where untrusted input or state reaches this component.
- [ ] Reproduce the weakness with the smallest non-destructive payload and record request/response.
- [ ] Confirm whether a server-side control (authn, authz, validation, encoding, quarantine) stops the attack.
- [ ] Assess the real consequence (confidentiality, integrity, availability, privilege) before writing the report.
- [ ] Compare with the matching OWASP/API/LLM skill in this arsenal for context-specific probes.

## Impact & consequences

- **SCOPE** Availability · **IMPACT** DoS: Crash, Exit, or Restart · **IMPACT** DoS: Resource Consumption (CPU) · **IMPACT** DoS: Resource Consumption (Memory) · **IMPACT** DoS: Resource Consumption (Other) · **NOTE** If an attacker can trigger the allocation of the limited resources, but the number or size of the resources is not controlled, then the most common result is denial of service. This would prevent valid users from accessing the product, and it could potentially have an impact on the surrounding environment, i.e., the product may slow down, crash due to unhandled errors, or lock out legitimate users. For example, a memory exhaustion attack against an application could slow down the application as well as its host operating system.
- **SCOPE** Access Control · **SCOPE** Other · **IMPACT** Bypass Protection Mechanism · **IMPACT** Other · **NOTE** In some cases it may be possible to force the product to fail open in the event of resource exhaustion. The state of the product -- and possibly the security functionality - may then be compromised.

### Observed examples

- **REFERENCE** CVE-2019-19911 · **DESCRIPTION** Chain: Python library does not limit the resources used to process images that specify a very large number of bands (CWE-1284), leading to excessive memory consumption (CWE-789) or an integer overflow (CWE-190). · **LINK** https://www.cve.org/CVERecord?id=CVE-2019-19911
- **REFERENCE** CVE-2020-7218 · **DESCRIPTION** Go-based workload orchestrator does not limit resource usage with unauthenticated connections, allowing a DoS by flooding the service · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-7218
- **REFERENCE** CVE-2020-3566 · **DESCRIPTION** Resource exhaustion in distributed OS because of insufficient IGMP queue management, as exploited in the wild per CISA KEV. · **LINK** https://www.cve.org/CVERecord?id=CVE-2020-3566
- **REFERENCE** CVE-2009-2874 · **DESCRIPTION** Product allows attackers to cause a crash via a large number o

## Remediation

- **PHASE** Architecture and Design · **DESCRIPTION** Design throttling mechanisms into the system architecture. The best protection is to limit the amount of resources that an unauthorized user can cause to be expended. A strong authentication and access control model will help prevent such attacks from occurring in the first place. The login application should be protected against DoS attacks as much as possible. Limiting the database access, perhaps by caching result sets, can help minimize the resources expended. To further limit the potential for a DoS attack, consider tracking the rate of requests received from users and blocking requests that exceed a defined rate threshold.
- **PHASE** Architecture and Design · **DESCRIPTION** Mitigation of resource exhaustion attacks requires that the target system either: recognizes the attack and denies that user further access for a given amount of time, or uniformly throttles all requests in order to make it more difficult to consume resources more quickly than they can again be freed. The first of these solutions is an issue in itself though, since it may allow attackers to prevent the use of the system by a particular valid user. If the attacker impersonates the valid user, they may be able to prevent the user from accessing the server in question. The second solution is simply difficult to effectively institute -- and even when properly done, it does not provide a full solution. It simply makes the attack require more resource

## Related

**Related weaknesses:** NATURE:ChildOf:CWE ID:664:VIEW ID:1000:ORDINAL:Primary

**Related attack patterns (CAPEC):** 147 227 492

**Taxonomy mappings**

- **TAXONOMY NAME** CLASP · **ENTRY NAME** Resource exhaustion (file descriptor, disk space, sockets, ...)
- **TAXONOMY NAME** OWASP Top Ten 2004 · **ENTRY ID** A9 · **ENTRY NAME** Denial of Service · **MAPPING FIT** CWE More Specific
- **TAXONOMY NAME** WASC · **ENTRY ID** 10 · **ENTRY NAME** Denial of Service
- **TAXONOMY NAME** WASC · **ENTRY ID** 41 · **ENTRY NAME** XML Attribute Blowup
- **TAXONOMY NAME** The CERT Oracle Secure Coding Standard for Java (2011) · **ENTRY ID** SER12-J · **ENTRY NAME** Avoid memory and resource leaks during serialization
- **TAXONOMY NAME** The CERT Oracle Se

## Notes

::TYPE:Theoretical:NOTE:Vulnerability theory is largely about how behaviors and resources interact. Resource exhaustion can be regarded as either a consequence or an attack, depending on the perspective. This entry is an attempt to reflect the underlying weaknesses that enable these attacks (or consequences) to take place.::TYPE:Other:NOTE:Database queries that take a long time to process are good DoS targets. An attacker would have to write a few lines of code to generate enough traffic to exceed the site's ability to keep up. This would effectively prevent authorized users from using the site at all. Resources can be exploited simply by ensuring that the target machine must do much more work and consume more resources in order to service a request than the attacker must do to initiate a 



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
