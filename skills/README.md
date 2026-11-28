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

## Planned initial skills
- `grilling`: Deeper structured interview for consequential designs and ADR drafting.
- `issue-planning`: Turning an agreed design into an itemized GitHub backlog with dependencies and Milestones via `gh`.
