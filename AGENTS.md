# Agent notes — project-map

Project facts for agents. Workstation/env facts live only in `$CODE_ROOT/MEMORIES.md`.

- Library package name: `project-map`; profiles in `profiles/stacks` and `profiles/roles`
- CLI binary: `lsgrouped`; optional aliases `lsmap` / `lsf` / `lsg` / `gls`; interactive `ls` override via alias only, never PATH
- `{FreeCLI}` cert badge truecolor: gray `#9CA3AF` braces/dash; Certified mint `#7DCEA0`; freecli.org cobalt `#3B6EA5` (letter colors in `badge.d` pending FreeCLI palette lock)
- Public domain for cert mark: `freecli.org` (owned); never put cert URL under `devcentr.org`
- Docs: https://docs.freecli.org/project-map/ (Antora hub; Valentus rolling `v2` + `snapshot: true`)
- Numbered versions need `@antora-supplemental/alias-component-to-latest` so `/component/` aliases to latest (antora/antora#291)