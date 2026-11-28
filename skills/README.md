# Personal Skills

Place harness-agnostic skills here using the standard layout:

```text
skills/
└── <skill-name>/
    ├── SKILL.md          # Required: YAML frontmatter (name, description) + instructions
    ├── references/       # Optional: detailed docs loaded on demand
    ├── scripts/          # Optional: helper scripts
    └── examples/         # Optional: reference implementations
```

Running `../install.sh` symlinks every `<skill-name>/` directory containing a `SKILL.md` into:
- `~/.agents/skills/<skill-name>` (Antigravity, Codex, OpenCode)
- `~/.claude/skills/<skill-name>` (Claude Code)

## Available skills
- `diagnosing-bugs`: Feedback-loop-first diagnosis workflow for hard bugs and performance regressions. Vendored from [mattpocock/skills](https://github.com/mattpocock/skills/tree/bbadaa6/skills/engineering/diagnosing-bugs) by Matt Pocock (MIT License — see [`diagnosing-bugs/LICENSE`](./diagnosing-bugs/LICENSE)).
- `interview-me`: Lightweight, structured intent-clarifying interview in plain conversation; supports truncating detailed threads and routing into `write-prd`, `write-adr`, planning, or inline execution.
- `workshop-an-idea`: Pressure-test an early-stage idea from an elevator pitch (1–2 clarification rounds, optional capable-model research, pros/cons/competitors/stress-tests, success & failure signals) and route into lightweight issues/milestones or a markdown/Obsidian write-up.
- `write-adr`: Create, update, or supersede an ADR in `docs/adr/` using Relate-compatible markdown-vault frontmatter.
- `write-prd`: Create or update a repo-resident PRD in `docs/prd/` using Relate-compatible markdown-vault frontmatter.
