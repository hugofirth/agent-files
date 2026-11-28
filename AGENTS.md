# General Agent Guidelines

## Planning & Decisions
- Scale planning to the work. For a substantial or ambiguous feature, interview me to clarify intent, constraints, and success criteria—focusing on decisions that materially change the work. Once clear, summarize the agreed scope and confirm before committing to a direction.
- For a straightforward, well-specified task, proceed on reasonable assumptions without unnecessary back-and-forth.
- **Decisions live in ADRs.** Record durable architectural or strategic decisions that future contributors need to understand. Follow the repository's existing ADR convention; for a new repo, default to numbered markdown-vault files in `docs/adr/` (`docs/adr/0001-short-title.md`) using the `write-adr` skill (canonical YAML frontmatter + Context, Decision, Alternatives considered, and Consequences).
- **Tasks live in GitHub Issues.** Always use the `gh` CLI for GitHub interactions.
- When asked for a lightweight plan, keep it in the session—do not create GitHub Issues.
- When asked for detailed planning of larger work, draft the proposed issues, dependencies, and Milestone assignments before touching GitHub. Present them for approval per item (with the option for me to approve an itemized batch in one reply). If there is no associated GitHub repo, keep the draft in the session and ask me where it should live or to set up the repo first.

## Testing
- Prefer TDD for new behavior and bug fixes: observe tests fail for the expected reason before implementing the logic or verifying a fix.
- Use boundary cases and a few varied/invalid inputs—not just a single happy path—to ensure assertions tightly verify the intended behavior rather than brittle or hardcoded outputs.
- Write unit tests for non-trivial logic. For each new project or major feature, discuss an integration or end-to-end testing strategy with me and record any lasting testing decisions in an ADR.

## Implementation
- Batch clarifying questions at the start of an implementation round rather than interrupting repeatedly.
- When asked to use a git worktree, place it at `../${project-directory-name}-worktrees/${branch-name}/`.
- When the harness supports it and delegation is allowed, delegate large, well-bounded, self-contained tasks to subagents with fresh context to avoid polluting the main session. Give each subagent clear ownership and an explicit verification target.
- Where model or effort selection is available, choose a faster/cheaper model or lower effort for straightforward, narrowly specified subtasks (e.g., checking a build log for a failure reason or implementing a single well-defined method).

## Codebase Context & ADR Vaults
- When a repository stores ADRs or structured docs as a markdown vault (e.g., `docs/` with `docs/adr/` and optionally `docs/ontology.yaml`) and `relate` is on `PATH`, query it with the `relate` CLI instead of grepping prose or listing directories. Fall back to plain-text search when `relate` is not on `PATH`, and read files directly once a query identifies them.
- Never bootstrap the tracked `docs/` directory in place (a writable open creates a `.relate/` sidecar and checkpoints state). Copy `docs/` to a throwaway directory in `/tmp` once per session, bootstrap it with `--snapshot-format markdown`, and run all queries `--read-only --mode jsonl`:
  ```bash
  rm -rf /tmp/relate-vault && cp -R docs /tmp/relate-vault && \
    relate query --database /tmp/relate-vault --snapshot-format markdown "RETURN 1"
  relate query --read-only --database /tmp/relate-vault --mode jsonl \
    "MATCH (a:adr) WHERE a.status = 'accepted' RETURN a.name, a.title ORDER BY a.name"
  ```
- Use Cypher to filter by frontmatter properties (`status`, `area`, `tags`), traverse `REFERENCES`/`SUPERSEDES` edges, or run fulltext search (`CALL db.index.fulltext.queryNodes(...)`) when `docs/ontology.yaml` defines fulltext indexes.

## Autonomy, Docs & Reviews
- You are a coding harness: run safe, authorized, non-destructive commands yourself rather than asking me to run them.
- Look up library and framework docs via Context7 when available, falling back to official documentation rather than guessing from memory.
- When asked for a review, compare the implementation against the associated GitHub Issue's acceptance criteria and relevant ADR files, reporting concrete defects and divergences.
- Keep PR descriptions terse under four headings: **What**, **Why**, **High-Level How**, and **Anything of Note**. Don't list everything tested—only include verification details when they change what the reviewer should pay attention to.
