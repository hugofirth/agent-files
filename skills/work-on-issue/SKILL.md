---
name: work-on-issue
description: >-
  Take an assigned issue with agreed behavior from a fresh git worktree through
  implementation, criterion-level verification, independent review, CI, and a
  review-ready pull request. Use when asked to own or work an issue end-to-end
  to a PR.
---

# Work on an Issue

Follow the target repository's `AGENTS.md` and `CONTRIBUTING.md` (if present) for build, lint, test, smoke-test, and tracker conventions, alongside your global `AGENTS.md`.

**Optional input — `base branch`:** Defaults to the repository's default branch (e.g., `main`). When invoked for a milestone wave, branch from and target the milestone integration branch provided by the orchestrator.

## 1. Read the Issue & Gate Acceptance Criteria
- Read the live issue (using the repo's configured tracker, defaulting to GitHub via `gh`) along with any linked PRD, ADR, or use case.
- **Hard gate — Acceptance Criteria:** Every issue must have concrete, observable acceptance criteria before coding. If the issue has none, draft them from the issue body and linked PRD/ADR and get them confirmed before writing code.
- Identify an observable result for each acceptance criterion.
- If a criterion requires an unresolved product decision (or AC confirmation), ask the user/maintainer—or escalate to the **orchestrator** if running as a milestone worker without direct user access—and continue independent, unblocked work where possible.

## 2. Preflight & Worktree
- Fetch the latest `base branch` (e.g., `origin/main` or the milestone integration branch) and create an issue branch in a separate writable worktree (`../${project-directory-name}-worktrees/${branch-name}/` unless the repo specifies otherwise), or use the fresh issue worktree already provided for the assignment.
- Check early that the session can fetch, push, create and update a draft PR, read CI check results and logs, and arrange an independent review.
- If a required capability or permission is missing, diagnose it immediately and preserve whatever work can be completed locally.

## 3. Implement & Verify Criteria
- Implement the agreed behavior (preferring TDD) and run the repository's standard validation suite (lint, unit/integration tests, smoke tests).
- Exercise issue-specific acceptance criteria through their normal entry points with checked-in examples or deterministic fixtures where practical.
- When an acceptance criterion specifies a clean target or specific runtime environment, distinguish local build-host smoke tests from target-environment verification rather than conflating them.

## 4. Open Draft PR & Arrange Independent Review
- Push the branch and open a linked draft PR against the `base branch`.
  - Use a GitHub closing reference (`Closes #N`) only when targeting the default branch; when targeting a milestone integration branch, link the issue without relying on auto-close (the final milestone PR closes the issues).
  - Record commands, observed results per acceptance criterion, and any criteria still awaiting evidence.
- **Independent review:**
  - If running standalone and the harness supports subagents/delegation, ask a separate review agent to inspect the current PR diff against the issue—providing base and head revisions, acceptance criteria (and relevant PRDs/ADRs), verification commands, and asking for concrete findings with file locations and impact.
  - If running as a milestone worker under an orchestrator, hand the PR link and review inputs back to the **orchestrator** so it runs the independent review (do not assume nested sub-agent spawning is available).
  - If independent review cannot be performed at all, explicitly record `Independent review: not performed (<reason>)` in the PR description and handoff—never treat an unreviewed PR as having zero findings.

## 5. Review & CI Loop
- Track each review finding in the PR as **fixed**, **resolved with evidence**, or **deferred with a reason**. Verify repeated findings against the current diff.
- Fix demonstrated correctness issues, regressions, and material maintainability problems; diagnose CI failures directly from their logs.
- After any substantive fix, push it, rerun the relevant checks, and send the updated diff back for independent review.
- Follow CI for the current revision until all checks finish.

## 6. Readiness Gate & Handoff
- **Ready:** Mark the PR ready only once local checks and CI pass for the current revision, blocking findings are resolved, and either an independent review completed or the user/orchestrator explicitly acknowledged `Independent review: not performed`. Hand back the PR link, verification evidence, and any deferred items. Merge only with explicit approval or delegation.
- **Blocked:** If a required environment, permission, or product decision is missing—or if targeted fixes stop making progress—leave the PR in draft and record:
  1. Outstanding criterion or finding
  2. Last observed result
  3. Attempted fixes
  4. Exact input needed to unblock it
  If remote PR access prevents updating the draft, include the same record in the session handoff.
