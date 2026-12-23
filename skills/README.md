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

Running `../install.sh` symlinks `AGENTS.md` (to `${CODEX_HOME:-~/.codex}/AGENTS.md`, `~/.claude/CLAUDE.md`, and `~/.gemini/GEMINI.md`) and every `<skill-name>/` directory containing a `SKILL.md` into:
- `~/.agents/skills/<skill-name>` (Codex, OpenCode, Antigravity CLI)
- `~/.claude/skills/<skill-name>` (Claude Code)
- `~/.gemini/config/skills/<skill-name>` (Antigravity global skills)

## Available skills
- `diagnosing-bugs`: Feedback-loop-first diagnosis workflow for hard, non-obvious bugs and performance regressions. Vendored and lightly adapted from [mattpocock/skills](https://github.com/mattpocock/skills/tree/bbadaa6/skills/engineering/diagnosing-bugs) by Matt Pocock (MIT License — see [`diagnosing-bugs/LICENSE`](./diagnosing-bugs/LICENSE)).
- `interview-me`: Lightweight, structured intent-clarifying interview in plain conversation; supports truncating detailed threads and routing into `write-prd`, `write-adr`, planning, or inline execution.
- `query-vault`: Query a repository's markdown vault (`docs/` or `<component>/docs/`) with the `relate` CLI via a safe throwaway `/tmp` copy.
- `work-on-issue`: Take an assigned issue with agreed behavior from a fresh git worktree through implementation, criterion-level verification, independent review, CI, and a review-ready pull request.
- `work-on-milestone`: Orchestrate a single milestone across dependency waves of `work-on-issue` sub-agents, integrate PRs, and deliver a runnable milestone demo.
- `workshop-an-idea`: Pressure-test an early-stage idea from an elevator pitch (1–2 clarification rounds, optional capable-model research, pros/cons/competitors/stress-tests, success & failure signals) and route into lightweight issues/milestones or an Obsidian / scratch write-up.
- `write-adr`: Create, update, or supersede an ADR (defaulting to `docs/adr/` with Relate-compatible markdown-vault frontmatter).
- `write-prd`: Create or update a repo-resident PRD (defaulting to `docs/prd/` with Relate-compatible markdown-vault frontmatter).

## Inactive skills
Archived skills kept in [`../inactive-skills/`](../inactive-skills/) (e.g., `golang-learning-coach`) are intentionally skipped by `install.sh`. Move one into `skills/` and re-run `../install.sh` to re-enable it.
