---
name: credit-optimizer
description: >-
  Use this skill during large-scale recon, multi-file code auditing, or
  long-running bug bounty hunts to conserve context window and API budget across
  subagents, file reads, and tool outputs.
---

# Credit & Context Optimizer

## Rules for Long Hunts
1. **Model tiering**: Use `flash` or `flash_lite` subagents for bulk log filtering, JS endpoint grepping, and triage sweeps; reserve `inherit`/`pro` for complex root-cause analysis and multi-step exploit chaining.
2. **Economic file reading**: Locate exact symbols/lines with `rg -n` first; read targeted line windows (`StartLine`/`EndLine`, <=150 lines) instead of full minified bundles or huge recon outputs.
3. **Output piping**: Redirect noisy recon (`subfinder`, `katana`, `nuclei`, `ffuf`) to files under `~/findings/<target>/` and inspect only `wc -l`, `head`, or `grep` matches.
4. **Combine with `caveman`**: Use concise telegraphic summaries between phases and avoid repeating already-verified findings in context.
