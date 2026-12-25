---
name: wstg-11-injection-readme-11-injection
description: "OWASP WSTG test WSTG-11-INJECTION-README — 11 Injection. Use when executing this test: objective, how to test, payloads, evidence to capture and escalation paths."
---

# WSTG-11-INJECTION-README — 11 Injection

**ID:** WSTG-11-INJECTION-README  ·  **Category:** wstg  ·  **Tags:** wstg, owasp, web, injection

> OWASP Web Security Testing Guide (v4.2) · category: Injection

## Query Languages

11.1 [SQL Injection](01-SQL_Injection.md)

- 11.1.1 [Oracle](01.1-Oracle.md)

- 11.1.2 [MySQL](01.2-MySQL.md)

- 11.1.3 [SQL Server](01.3-SQL_Server.md)

- 11.1.4 [PostgreSQL](01.4-PostgreSQL.md)

- 11.1.5 [MS Access](01.5-MS_Access.md)

- 11.1.6 [ORM Injection](01.6-ORM_Injection.md)

11.2 [NoSQL Injection](02-NoSQL_Injection.md)

11.3 [LDAP Injection](03-LDAP_Injection.md)

11.4 [XPath Injection](04-XPath_Injection.md)

## Code Execution

11.5 [Code Injection](05-Code_Injection.md)

- 11.5.1 [File Inclusion](05.1-File_Inclusion.md)

11.6 [Command Injection](06-Command_Injection.md)

11.7 [Server-side Template Injection](07-Server-side_Template_Injection.md)

11.8 [SSI Injection](08-SSI_Injection.md)

11.9 [Format String Injection](09-Format_String_Injection.md)

## Data Formats and Parsers

11.10 [XML Injection](10-XML_Injection.md)

11.11 [JSON Parser Differentials](11-JSON_Parser_Differentials.md)

11.12 [CSV Injection](12-CSV_Injection.md)

11.13 [Insecure Deserialization](13-Insecure_Deserialization.md)

11.14 [Server-side Document Rendering Injection](14-Server-side_Document_Rendering_Injection.md)

## Data Manipulation

11.15 [Prototype Pollution](15-Prototype_Pollution.md)

11.16 [Mass Assignment](16-Mass_Assignment.md)

11.17 [Unicode Normalization and Case Mapping](17-Unicode_Normalization_and_Case_Mapping.md)

## Protocol and Message Injection

11.18 [HTTP Parameter Pollution](18-HTTP_Parameter_Pollution.md)

11.19 [HTTP Response Splitting](19-HTTP_Response_Splitting.md)

11.20 [HTTP Request Smuggling](20-HTTP_Request_Smuggling.md)

11.21 [Host Header Injection](21-Host_Header_Injection.md)

11.22 [IMAP SMTP Injection](22-IMAP_SMTP_Injection.md)

## Server-side Requests and URL Manipulation

11.23 [Server-Side Request Forgery](23-Server-Side_Request_Forgery.md)

11.24 [Server-side URL Redirect](24-Server-side_URL_Redirect.md)

## Resource Exhaustion

11.25 [Regular Expression Denial of Service](25-Regular_Expression_Denial_of_Service.md)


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
