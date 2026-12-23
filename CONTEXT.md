# Conversation Context (`agent-files`)

This file captures the context and decisions from the initial design session so iteration can continue seamlessly on another machine.

## Goal
Build a personal, harness-agnostic repository (`hugofirth/agent-files`) holding:
1. A shared, concise `AGENTS.md` for everyday cross-harness defaults (Antigravity, Codex, Claude Code, etc.).
2. A small, deliberate set of portable `skills/<name>/SKILL.md` workflows for heavier procedures invoked intentionally.

## Key Decisions & Architecture Notes

### 1. Skills Repo vs. Harness-Specific Plugin
- **Decision:** Keep the repo structured as a plain Git repo (`AGENTS.md` + `skills/<name>/SKILL.md`) rather than locking into a harness-specific plugin first.
- **Why:** `SKILL.md` (YAML frontmatter with `name` + `description`, plus optional `references/`, `scripts/`, `examples/`) is portable across Antigravity, Claude Code, Codex, Gemini CLI, Cursor, and `npx skills`. Plugins differ slightly by manifest (`plugin.json`, `.claude-plugin/plugin.json`, `gemini-extension.json`) and are best reserved for bundling rules + hooks + MCP servers under a single toggle.
- **Future optionality:** A minimal `plugin.json` (Antigravity) and/or `.claude-plugin/plugin.json` (Claude Code) can be dropped into the repo root later without changing the `skills/` layout.
- **Note on `skill-creator`:** Antigravity does not ship a dedicated built-in `skill-creator` skill/plugin (it includes `agy-customizations`, `plugin` / `/plugin`, and `/learn`), though standard third-party `skill-creator` skills can be added to `~/.gemini/skills/` or `~/.agents/skills/` if desired.

### 2. Cross-Harness Wiring
`./install.sh` handles cross-harness symlinking (preserving existing files/symlinks with unique timestamped backups and pruning stale links into this repo):
- **Antigravity / Gemini CLI:** Symlinks `AGENTS.md` to `~/.gemini/GEMINI.md` and each skill to `~/.gemini/config/skills/<name>` (as well as `~/.agents/skills/<name>`). Alternatively, skills can be pointed directly at a checkout via `~/.gemini/config/skills.json` using an absolute path (e.g., `"/Users/<you>/Projects/agent-files/skills"`).
- **Codex:** Symlinks `AGENTS.md` to `${CODEX_HOME:-~/.codex}/AGENTS.md` and skills to `~/.agents/skills/<name>`.
- **Claude Code:** Symlinks `AGENTS.md` to `~/.claude/CLAUDE.md` and skills to `~/.claude/skills/<name>`. In per-repo setups where older Claude Code versions predate direct `AGENTS.md` support, a sibling `CLAUDE.md` containing `@AGENTS.md` keeps `AGENTS.md` as the single source of truth.
- **Skill variants:** When authoring personal variants of existing skills, either uninstall the upstream copy and keep the canonical name, or give the variant a distinct name/prefix and explicitly state in `description` when to prefer it.

### 3. Evolution of `AGENTS.md` & Skills
`AGENTS.md` synthesizes the original draft with multi-agent reviews and defines the four-artifact documentation model (Issues, PRDs, ADRs, Executable Specs & Contracts):
- **Scaled process to the work:** Uses `interview-me` for substantial or ambiguous features while letting straightforward, well-specified tasks proceed on reasonable assumptions.
- **PRDs & ADRs (Relate-compatible defaults):** Respects an existing repo's PRD/ADR conventions before defaulting to numbered markdown-vault files in `docs/prd/0001-short-title.md` (`write-prd`) and `docs/adr/0001-short-title.md` (`write-adr`). Uses per-session `/tmp` vault copies for safe read-only `relate` queries and title-first discovery.
- **Issues & Milestones:** Acceptance Criteria are derived and added to tracking issues once a PRD merges (can be drafted in-session earlier); larger planning drafts proposed issues, dependencies, and Milestones for per-item or single-reply batch approval before touching the tracker.
- **Testing:** Refined TDD to require observing a test fail *for the expected reason*, replaced "lightly fuzz" with boundary cases and varied/invalid inputs, and scoped unit tests to non-trivial logic.
- **Worktrees & Delegation:** Preserved the exact worktree convention (`../${project-directory-name}-worktrees/${branch-name}/`), with a reminder to open a new session in the worktree after creation to avoid permission prompts and a prompt to clean up the worktree once its scope appears finished (e.g., after its PR merges). Added explicit subagent ownership + verification targets and harness-support guards for delegation and model/effort selection.
- **Docs, Reviews & PRs:** Added official-docs fallback when Context7 isn't available; anchored reviews to issue acceptance criteria, PRDs, and ADRs with concrete defects/divergences; terse PRs include an **Acceptance Criteria** section (1–2 sentences of evidence per criterion, when applicable) and only include verification details when they affect what the reviewer should inspect.

## Current Skills & Open Threads
1. **Current skills under `skills/`:** `workshop-an-idea`, `interview-me`, `write-prd`, `write-adr`, `diagnosing-bugs`, `work-on-issue`, and `work-on-milestone` (see `skills/README.md` and `WORKFLOW.md`).
2. **Keep repo-specific verification and tooling in each repo's `AGENTS.md`** (`work-on-issue` owns the generic worktree → draft PR → independent review → CI lifecycle and defers to repo docs for build/test/smoke commands).
3. **Evaluate adding later** (only if repeated procedures outgrow `AGENTS.md`): an ADR/PRD/issue-aware code review skill or an issue-planning skill.
4. **Open details to decide while iterating:**
   - Whether branch names containing `/` (e.g., `feat/auth`) in `../${project-directory-name}-worktrees/${branch-name}/` should stay nested or flatten `/` to `-`.
