---
name: work-on-milestone
description: >-
  Orchestrate a single milestone from dependency analysis through parallel
  work-on-issue sub-agents, PR integration, and a runnable milestone demo. Use
  when asked to own or work through a milestone end-to-end.
---

# Work on a Milestone

Orchestrate a single milestone using the harness's built-in subagent/teamwork capabilities, delegating individual issues via the `work-on-issue` skill and converging them into a demoable result.

## 1. Lock Scope & Preflight
- Read the target milestone, all of its open issues, and any linked PRDs, ADRs, and agreed **Demo design** (using the repo's configured tracker, defaulting to GitHub via `gh`).
- Focus on **one milestone at a time**. If asked to parallelize across multiple milestones, push back briefly and confirm before proceeding.
- Check for blocking open questions, missing PRDs/ADRs, or open clarification issues required before implementation. Surface blockers early while continuing unblocked work where possible.

## 2. Partition into Dependency Waves
- Analyze dependencies across the milestone's issues (shared schemas, interfaces, migrations, core modules, or heavily overlapping files).
- Group issues into sequential **waves**:
  - **Wave 1:** Foundational / shared-contract issues that downstream issues depend on.
  - **Subsequent waves:** Independent issues that can safely run in parallel without heavy merge or semantic conflicts.
- Keep wave plans lightweight—share the proposed wave order briefly before fanning out if there are non-obvious trade-offs.

## 3. Delegate Each Wave via `work-on-issue`
- For each issue in the active wave, spin up a sub-agent (or worker) in its own writable git worktree with explicit instructions to follow the `work-on-issue` skill.
- Give each worker:
  - The issue reference, acceptance criteria, and relevant PRD/ADR links
  - Any shared contracts or conventions established by earlier waves
  - Clear ownership boundaries so parallel workers don't step on each other's files
- **Scope & doc hygiene during execution:** If a worker discovers a wrong assumption or conflicting ADR/PRD, open a focused update PR rather than silently diverging. If non-MVP scope surfaces, file a tentative issue in a `post-MVP` milestone instead of expanding the active milestone.

## 4. Integrate PRs & Verify Convergence
- Do not assume individually green PRs compose cleanly. As a wave's PRs pass local checks, independent review, and CI:
  - Integrate or rebase them cleanly in dependency order (onto a milestone integration branch or the default branch per repo/approval rules).
  - Resolve cross-PR drift or merge conflicts and re-run the repository's validation suite on the combined state before starting the next dependent wave.
- Never merge into the default branch without explicit maintainer approval or delegation.

## 5. Produce & Present the Demo
- Once all milestone PRs are integrated and green, execute the milestone's **Demo design** against the integrated state.
- **Show, don't tell:** Deliver something tangible—a single command to run, a launched local web preview, or (for non-UX work) concrete examples and diagrams demonstrating the integrated behavior end-to-end.
- Summarize the milestone's PRs, acceptance-criteria evidence, and any deferred items or open clarification issues.

## 6. Demo Gate & Follow-Up
- **Demo passes:** Prompt/update any affected PRD (`implemented`) and ADR (`implemented`/`superseded`) statuses. For full-loop milestones, note readiness for a **Production ready audit** (security, performance, fitness vs. MVP, documentation—fixing small items inline, attaching urgent items to this milestone, and deferring non-urgent hardening to an `MVP Complete` milestone).
- **Demo feedback:** Capture feedback by refining existing issues or creating new issues attached to the milestone, then loop back through `work-on-issue` / `work-on-milestone`.
