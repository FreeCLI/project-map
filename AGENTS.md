# Agent notes — project-map

Project facts for agents. Workstation/env facts live only in `$CODE_ROOT/MEMORIES.md`.

- Library package name: `project-map`; profiles in `profiles/stacks` and `profiles/roles`
- CLI binary: `lsgrouped`; optional aliases `lsmap` / `lsf` / `lsg` / `gls`; interactive `ls` override via alias only, never PATH
- `{FreeCLI}` cert badge truecolor (TTY `on-dark`): gray `#9CA3AF` braces/dash; letters F `#8ECAE6`, r `#CDB4DB`, e `#95D5B2`, e `#F4A261`, C `#E76F51`, L `#E9ECEF`, I `#48CAE4`; Certified mint `#7DCEA0`; freecli.org cobalt `#3B6EA5`. `badge.d` still emits the pre-rename `{OSO}` string until that helper is switched.
- Public domain for cert mark: `freecli.org` (owned); never put cert URL under `devcentr.org`
- Docs: https://docs.freecli.org/project-map/ (Antora hub; Valentus rolling `v2` + `snapshot: true`)
- Numbered versions need `@antora-supplemental/alias-component-to-latest` so `/component/` aliases to latest (antora/antora#291)