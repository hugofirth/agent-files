---
name: work-on-milestone
description: >-
  Orchestrate a single milestone from dependency analysis through parallel
  work-on-issue sub-agents, PR integration, and a runnable milestone demo. Use
  when asked to own or work through a milestone end-to-end.
---

# Work on a Milestone

Orchestrate a single milestone using the harness's built-in subagent/teamwork capabilities, delegating individual issues via the `work-on-issue` skill and converging them on a milestone integration branch into a demoable result.

## 1. Lock Scope, Demo Design & Preflight
- Read the target milestone, its description, all open issues, and any linked PRDs and ADRs (using the repo's configured tracker, defaulting to GitHub via `gh`).
- Focus on **one milestone at a time**. If asked to parallelize across multiple milestones, push back briefly and confirm before proceeding.
- **Demo design:** Read the agreed **Demo design** from the **milestone description**. If none is recorded yet, draft a concise demo design (what we will run/show at the end) and get it confirmed before fanning out.
- Check for blocking open questions, missing PRDs/ADRs, or issues lacking acceptance criteria. Surface blockers early while continuing unblocked work where possible.

## 2. Create Integration Branch & Partition into Waves
- Default to a dedicated **milestone integration branch** (e.g., `milestone/<slug>`) branched from the latest default branch (`origin/main`), so Wave 2+ can build directly on integrated Wave 1 code without requiring premature merges to the default branch.
- Analyze dependencies across the milestone's issues (shared schemas, interfaces, migrations, core modules, or heavily overlapping files) and group them into sequential **waves**:
  - **Wave 1:** Foundational / shared-contract issues that downstream issues depend on.
  - **Subsequent waves:** Independent issues that can safely run in parallel without heavy merge or semantic conflicts.
- If multiple parallel workers need to author ADRs or PRDs in the same `docs/` directory, pre-assign their `NNNN` numbers upfront (or reconcile numbers during wave integration) so parallel branches do not collide.
- Share the proposed wave order briefly before fanning out if there are non-obvious trade-offs.

## 3. Delegate Each Wave via `work-on-issue`
- For each issue in the active wave, spin up a sub-agent (or worker) in its own writable git worktree with explicit instructions to follow `work-on-issue` using the **milestone integration branch** as its `base branch`.
- Give each worker:
  - The issue reference, acceptance criteria (confirming drafted ACs before coding if missing), and relevant PRD/ADR links
  - Any shared contracts, conventions, or pre-assigned ADR/PRD numbers established by earlier waves
  - Clear ownership boundaries so parallel workers don't step on each other's files
- **Orchestrator owns review & escalation:** Workers may not be able to reach the user directly or spawn nested sub-agents. Proxy product decisions/AC confirmations between workers and the user, and run an **independent review sub-agent** against each worker's PR diff yourself before integrating it.
- **Scope & doc hygiene:** If a worker discovers a wrong assumption or conflicting ADR/PRD, open a focused update PR rather than silently diverging. File non-MVP scope to a `post-MVP` milestone instead of expanding the active milestone.

## 4. Integrate Waves & Open Final Milestone PR
- Do not assume individually green PRs compose cleanly. As each wave's PRs pass local checks, orchestrator-run independent review, and CI:
  - Integrate/merge them into the milestone integration branch in dependency order.
  - Resolve cross-PR drift or merge conflicts and re-run the repository's validation suite on the combined integration branch before launching the next dependent wave.
- Once all waves are integrated and green, open (or update) the **final milestone PR** from the milestone integration branch against the default branch with `Closes #...` references for all completed milestone issues (GitHub closing keywords only fire on the default branch). Never merge into the default branch without explicit maintainer approval or delegation.

## 5. Produce & Present the Demo
- Execute the milestone's **Demo design** (from the milestone description) against the integrated milestone branch.
- **Show, don't tell:** Deliver something tangible—a single command to run, a launched local web preview, or (for non-UX work) concrete examples and diagrams demonstrating the integrated behavior end-to-end.
- Summarize the milestone PR link, acceptance-criteria evidence, and any deferred items or open clarification issues.

## 6. Demo Gate & Follow-Up
- **Demo passes:** Update (or prompt to update) affected PRD (`implemented`/`superseded`) and ADR (`accepted` → `implemented` in the implementing PR) statuses. For full-loop milestones, note readiness for a **Production ready audit** (security, performance, fitness vs. MVP, documentation—fixing small items inline, attaching urgent items to this milestone, and deferring non-urgent hardening to an `MVP Complete` milestone).
- **Demo feedback:** Capture feedback by refining existing issues or creating new issues attached to the milestone, then loop back through `work-on-issue` / `work-on-milestone`.
