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
- **Antigravity:** Reads `AGENTS.md` directly. Can load skills straight from a local checkout without copying via `~/.gemini/config/skills.json`:
  ```json
  {
    "entries": [
      { "path": "~/Projects/agent-files/skills" }
    ]
  }
  ```
  (Also scans `~/.agents/skills/` and `~/.gemini/skills/`.)
- **Codex:** Reads `AGENTS.md` directly and supports `~/.agents/skills/`.
- **Claude Code:** Versions predating direct `AGENTS.md` support (e.g., 2.1.263 on macOS) can keep `AGENTS.md` as the single source of truth by adding a sibling `CLAUDE.md` containing `@AGENTS.md`.
- **Skill variants:** When authoring personal variants of existing skills, either uninstall the upstream copy and keep the canonical name, or give the variant a distinct name/prefix and explicitly state in `description` when to prefer it.

### 3. Evolution of Candidate `AGENTS.md`
The candidate `AGENTS.md` in this repo synthesizes the original draft with reviews from two independent agents. Key refinements incorporated:
- **Scaled process to the work:** Scoped the upfront interview to substantial or ambiguous features (clarifying intent, constraints, success criteria, and material decisions) while letting straightforward, well-specified tasks proceed on reasonable assumptions.
- **ADRs:** Focused on *durable* decisions; respects an existing repo's ADR convention before defaulting to numbered `adr/0001-short-title.md` at repo root.
- **GitHub Issues & Milestones:** Added dependency drafting, per-item approval with an explicit option to approve an itemized batch in one reply (avoiding turn-by-turn fatigue), and keeping drafts in-session when no GitHub repo exists yet.
- **Testing:** Refined TDD to require observing a test fail *for the expected reason*, replaced "lightly fuzz" with boundary cases and varied/invalid inputs (to avoid unwanted fuzzing frameworks or flaky randomized tests), and scoped unit tests to non-trivial logic.
- **Worktrees & Delegation:** Preserved the exact worktree convention (`../${project-directory-name}-worktrees/${branch-name}/`). Added explicit subagent ownership + verification targets and harness-support guards for delegation and model/effort selection.
- **Docs, Reviews & PRs:** Added official-docs fallback when Context7 isn't available; anchored reviews to issue acceptance criteria + relevant ADRs with concrete defects/divergences; allowed verification details in terse PRs only when they affect what the reviewer should inspect.

## Next Steps / Open Threads
1. **Create the first two skills under `skills/`:**
   - `grilling`: Deeper structured interview workflow for consequential designs, leading into confirmed scope and ADR drafting.
   - `issue-planning`: Turning an agreed design into an itemized GitHub backlog with dependencies and Milestones via `gh` (with human-in-the-loop approval).
2. **Keep project-specific workflows in their respective repos** (e.g., Simulacra's worktree + linked PR + independent review workflow belongs with Simulacra, not here).
3. **Evaluate adding later** (only if repeated procedures outgrow `AGENTS.md`): a shared debugging skill or an ADR/issue-aware code review skill.
4. **Open details to decide while iterating:**
   - Whether branch names containing `/` (e.g., `feat/auth`) in `../${project-directory-name}-worktrees/${branch-name}/` should stay nested or flatten `/` to `-`.
   - How to distribute/sync `AGENTS.md` and `skills/` across machines (symlinks, dotfiles script, `skills.json`, sibling `CLAUDE.md` with `@AGENTS.md`, or plugin manifests).
