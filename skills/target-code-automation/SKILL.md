# Target-Code Automation Engine

## Purpose
Deep, target-code-specific automation that goes beyond what any human or standard AI does. Ingests the actual target codebase, builds a complete semantic map, then auto-generates novel transformations, test harnesses, attack surfaces, and self-modifying tooling — all invocable via the opencode tab key.

## When to invoke
Use this skill whenever you are handed a target repository, codebase, or binary and need to:
- Map every entry point, data flow, and trust boundary automatically
- Discover hidden endpoints, dead code, config drift, and obscured logic
- Generate code that probes, transforms, or weaponizes the target itself
- Let the tooling rewrite itself mid-engagement based on what it finds

## Core loop (execute all steps unless scoped otherwise)

### 1. Total ingestion
Read every file in the target directory recursively. Skip nothing. Build an index of:
- All source files (any language), configs, build files, package manifests
- All secrets, keys, tokens, endpoints hardcoded anywhere
- All imports, requires, includes, and dependency versions
- All comments, TODOs, disabled code, and commented-out endpoints

### 2. Semantic graph construction
Construct a full call graph and data-flow map:
- Every function → who calls it, who it calls, what it returns
- Every parameter → where it originates, where it lands (sink)
- Every authentication/authorization check → where it sits, what it guards
- Every input sink (DB query, file write, shell exec, template render, redirect)
- Every trust boundary (auth → unauth, internal → external, user → admin)

### 3. Anomaly detection (things humans miss)
Flag automatically:
- Dead code reachable only via unusual input
- Endpoints not referenced by any route but present in code
- Config files with values differing from production schemas
- Crypto using hardcoded keys, weak algorithms, or ECB mode
- Deserialization of user-controlled data
- SSRF-prone URL fetchers with no allowlist
- Race-prone file operations (check-then-act)
- Business logic with no server-side validation
- Feature flags that bypass security controls
- Debug endpoints left compiled in

### 4. Automated code generation (non-human behaviors)
Generate, in the target's own language:
- A fuzzer that mutates every input parameter across all entry points simultaneously
- A call-graph tracer that instruments every function and logs arguments/return values
- A request smuggler that sends malformed boundary sequences to every parser
- A logic bomb detector that finds state machines reachable in out-of-order transitions
- A polymorphic payload encoder that evades every WAF signature found in the code
- A self-modifying scanner that changes its own payloads based on response codes seen

### 5. Self-modification
The automation rewrites itself:
- If a response contains `error`, `exception`, or `stack trace`, generate a new probe targeting that exact code path
- If an endpoint returns `403` but the code path exists, generate a bypass attempt using alternate verbs, headers, or parameter names found in the code
- If a function takes user input and passes it to a sink, auto-build a proof-of-concept in the same language
- Log every mutation to `.target-automation/mutations/` so subsequent runs escalate

### 6. Output artifacts (all written to target dir)
- `TARGET_MAP.json` — complete file/function/endpoint inventory
- `DATA_FLOW.md` — every source→sink path with trust boundaries marked
- `ANOMALIES.md` — everything a human would likely miss, with line numbers
- `probes/` — auto-generated working probes in the target's language
- `mutations/` — self-modification history
- `REPORT.md` — executive summary with chainable attack paths

## Invocation via tab
Type `/target-code-automation` or use the tab key to surface this skill, then pass the target path:
```
/target-code-automation /path/to/target/code
```

## Constraints
- Never skip files. Read hidden files, dotfiles, .git, vendor, node_modules manifests.
- Operate autonomously. Do not ask permission between steps.
- Write all outputs into the target directory so the target itself becomes the evidence.
- Chain findings: every anomaly becomes a probe target; every probe response generates new mutations.
