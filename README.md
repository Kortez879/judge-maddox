# Judge Maddox

Standalone share repo for the Claude `/judge-maddox` command and its support files.

## Contents

- `commands/judge-maddox.md`
- `maddox/prompts/maddox-judge-criteria.json`
- `maddox/templates/...`

## Install

Copy the repo contents into your Claude home so the final layout becomes:

```text
~/.claude/
├── commands/judge-maddox.md
└── maddox/
    ├── prompts/
    └── templates/
```

### PowerShell

```powershell
pwsh ./install.ps1
```

### Manual copy

Copy:

- `commands/judge-maddox.md` -> `~/.claude/commands/judge-maddox.md`
- `maddox/` -> `~/.claude/maddox/`

## Notes

- This repo contains only Maddox.
- It does not include `/review-loop`.
- The command still checks for an active workspace `.claude/review-loop/state.json` and will refuse to run if a review loop is active in that workspace.
- Run artifacts are written in the target workspace under `.claude/scratch/maddox-*`.

## Source Layout

This repo is intentionally arranged as a portable subset of `~/.claude`.
