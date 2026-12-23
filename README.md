# agent-files

Personal, harness-agnostic guidelines ([`AGENTS.md`](AGENTS.md)) and portable agent skills ([`skills/`](skills/README.md)) for Antigravity, Claude Code, Codex, and other `SKILL.md`-compatible coding agents.

## Install

```bash
./install.sh
```

`install.sh` symlinks:
- `AGENTS.md` → `~/.codex/AGENTS.md`, `~/.claude/CLAUDE.md`, and `~/.gemini/GEMINI.md`
- `skills/<name>/` → `~/.agents/skills/`, `~/.claude/skills/`, and `~/.gemini/config/skills/`

Any pre-existing files or symlinks replaced during install are backed up into the gitignored `.install-backups/` directory inside this repo.

## What's Inside

- [`AGENTS.md`](AGENTS.md) — Shared everyday guidelines (planning, four-artifact docs model, testing, worktrees, reviews, and PR conventions).
- [`WORKFLOW.md`](WORKFLOW.md) — Full and lightweight software-factory workflow diagrams and guidance.
- [`skills/`](skills/README.md) — Active skills (`workshop-an-idea`, `interview-me`, `write-prd`, `write-adr`, `work-on-issue`, `work-on-milestone`, `diagnosing-bugs`).
- [`inactive-skills/`](inactive-skills/) — Archived skills skipped by `install.sh`.
- [`CONTEXT.md`](CONTEXT.md) — Design decisions and cross-harness notes.

## License

MIT — see [`LICENSE`](LICENSE). Third-party vendored skills retain their own license files (see [`skills/diagnosing-bugs/LICENSE`](skills/diagnosing-bugs/LICENSE)).
