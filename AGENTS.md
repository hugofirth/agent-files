# General Agent Guidelines

## Planning & Decisions
- Scale planning to the work. For a substantial or ambiguous feature, interview me to clarify intent, constraints, and success criteria—focusing on decisions that materially change the work. Once clear, summarize the agreed scope and confirm before committing to a direction.
- For a straightforward, well-specified task, proceed on reasonable assumptions without unnecessary back-and-forth.
- **Decisions live in ADRs.** Record durable architectural or strategic decisions that future contributors need to understand. Follow the repository's existing ADR convention; for a new repo, default to lightweight numbered files in a root `adr/` directory (`adr/0001-short-title.md` capturing Context/Rationale, Decision, and Consequences).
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

## Autonomy, Docs & Reviews
- You are a coding harness: run safe, authorized, non-destructive commands yourself rather than asking me to run them.
- Look up library and framework docs via Context7 when available, falling back to official documentation rather than guessing from memory.
- When asked for a review, compare the implementation against the associated GitHub Issue's acceptance criteria and relevant ADR files, reporting concrete defects and divergences.
- Keep PR descriptions terse under four headings: **What**, **Why**, **High-Level How**, and **Anything of Note**. Don't list everything tested—only include verification details when they change what the reviewer should pay attention to.
