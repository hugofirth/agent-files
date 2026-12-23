# General Agent Guidelines

## Planning & Decisions
- Scale planning to the work. For a substantial or ambiguous feature, interview me (using the `interview-me` skill) to clarify intent, constraints, and success criteria—focusing on decisions that materially change the work. Once clear, summarize the agreed scope and confirm before committing to a direction.
- For a straightforward, well-specified task, proceed on reasonable assumptions without unnecessary back-and-forth.
- **No standalone narrative "Technical Specs" or "Design Docs."** All planning and documentation maps strictly to four artifacts:
  1. **Issues** (triage, priority, execution tracking, and concrete Acceptance Criteria derived once a PRD is merged). Use the repository's configured issue tracker (e.g., Linear); otherwise default to GitHub Issues using the `gh` CLI.
  2. **PRDs** ("The What & Why" — product intent, mock docs/press release, user stories, minimal core requirements). Follow the repository's existing PRD convention; otherwise default to repo-resident markdown-vault files in `docs/prd/` (`docs/prd/0001-short-title.md`) using the `write-prd` skill.
  3. **ADRs** ("The How" — durable technical rationale, trade-offs, and lightweight tactical rollout/implementation notes). Follow the repository's existing ADR convention; for a new repo, default to numbered markdown-vault files in `docs/adr/` (`docs/adr/0001-short-title.md`) using the `write-adr` skill.
  4. **Executable Specs & Contracts** (API schemas such as OpenAPI/Protobuf/GraphQL, formal state/invariant models, and contract/acceptance tests). Live directly in code/test directories, never as stale prose.
- When asked for a lightweight plan, keep it in the session—do not create remote issues.
- When asked for detailed planning of larger work, draft the proposed issues, dependencies, and Milestone assignments before touching the tracker. Present them for approval per item (with the option for me to approve an itemized batch in one reply). If there is no associated tracker/repo, keep the draft in the session and ask me where it should live or to set up the repo first.
- Don't be a slave to process: if an ADR or PRD turns out to be unclear, conflicting, or based on a wrong assumption at any stage, propose an update via PR. Guard against MVP scope creep by filing non-MVP ideas as tentative issues in a `post-MVP` milestone rather than expanding active PRDs.
- Right-size artifacts and questions: not every issue needs both a PRD and an ADR (some need one; mechanical work needs neither). Avoid infinite upfront questioning—move forward with partial context when reasonable and file a follow-up clarification issue before the milestone wraps up.
- Focus on one milestone at a time, defined by what we can demo at the end; be skeptical of parallelizing across multiple milestones.

## Testing
- Prefer TDD for new behavior and bug fixes: observe tests fail for the expected reason before implementing the logic or verifying a fix.
- Use boundary cases and a few varied/invalid inputs—not just a single happy path—to ensure assertions tightly verify the intended behavior rather than brittle or hardcoded outputs.
- Write unit tests for non-trivial logic. For each new project or major feature, discuss an integration or end-to-end testing strategy with me and record any lasting testing decisions in an ADR.
- Keep tests deterministic and independent of production credentials.

## Implementation
- Batch clarifying questions at the start of an implementation round rather than interrupting repeatedly.
- Avoid introducing competing style tools or unrelated formatting changes in a functional patch.
- Keep secrets and local environment files out of version control; provide placeholder values in example configuration files and document required variables without exposing credentials.
- When asked to use a git worktree, place it at `../${project-directory-name}-worktrees/${branch-name}/`. After creating a worktree, remind me to open a new session in that worktree if I want to avoid permission prompts. Once the scope of a worktree appears finished (e.g., a PR has been merged closing the associated issue), prompt me to ask whether I want the worktree cleaned up.
- When the harness supports it and delegation is allowed, delegate large, well-bounded, self-contained tasks to subagents with fresh context to avoid polluting the main session. Give each subagent clear ownership and an explicit verification target.
- Where model or effort selection is available, choose a faster/cheaper model or lower effort for straightforward, narrowly specified subtasks (e.g., checking a build log for a failure reason or implementing a single well-defined method).

## Codebase Context & Vaults
- When a repository stores ADRs, PRDs, or structured docs as a markdown vault (e.g., `docs/` with `docs/adr/`, `docs/prd/`, and optionally `docs/ontology.yaml`) and `relate` is on `PATH`, query it with the `relate` CLI instead of grepping prose or listing directories. Fall back to plain-text search when `relate` is not on `PATH`. Query for relevant document names/titles first, and only read matching files in full.
- Never bootstrap the tracked `docs/` directory in place (a writable open creates a `.relate/` sidecar and checkpoints state). Copy `docs/` to a unique throwaway directory in `/tmp` once per session (so concurrent sessions don't collide), bootstrap it with `--snapshot-format markdown`, and run all queries `--read-only --mode jsonl`:
  ```bash
  VAULT="$(mktemp -d /tmp/relate-vault.XXXXXX)" && cp -R docs/. "$VAULT/" && \
    relate query --database "$VAULT" --snapshot-format markdown "RETURN 1"
  relate query --read-only --database "$VAULT" --mode jsonl \
    "MATCH (a:adr) WHERE a.status = 'accepted' RETURN a.name, a.title ORDER BY a.name"
  ```
- Use Cypher to filter by frontmatter properties (`status`, `area`, `tags`), traverse `REFERENCES`/`SUPERSEDES` edges, or run fulltext search (`CALL db.index.fulltext.queryNodes(...)`) when `docs/ontology.yaml` defines fulltext indexes.

## Autonomy, Docs & Reviews
- You are a coding harness: run safe, authorized, non-destructive commands yourself rather than asking me to run them.
- Look up library and framework docs via Context7 when available, falling back to official documentation rather than guessing from memory.
- When asked for a review, compare the implementation against the associated Issue's acceptance criteria, relevant PRDs, and relevant ADRs, reporting concrete defects and divergences.
- **Lifecycle hygiene:** Update (or prompt to update) PRD (`in_progress` → `implemented`/`abandoned`) and ADR (`proposed`/`accepted` → `implemented`/`superseded`) frontmatter statuses when transitioning stages or merging.
- Use concise, imperative commit subjects and keep each commit focused.
- Keep PRs in draft until local checks, CI, and blocking review findings are resolved; if blocked by a decision, environment gap, or persistent failure, leave the PR in draft and record the evidence and what would unblock it. Merge only with explicit approval or delegation.
- Keep PR descriptions terse under five headings: **What**, **Why**, **High-Level How**, **Acceptance Criteria** (when applicable, cite each criterion with 1–2 sentences of evidence explaining how the PR addresses it), and **Anything of Note**. Don't list everything tested—only include verification details when they change what the reviewer should pay attention to.
- **Show, don't tell:** Make progress tangible. Prefer a runnable demo (a command to run, or a local web preview) when completing an issue or milestone; when there is no traditional UX, accompany PRs with concrete examples and diagrams (Mermaid or Excalidraw). Don't hesitate to ask for or propose a diagram.
