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

## 1. Read the Issue & Map Acceptance Criteria
- Read the live issue (using the repo's configured tracker, defaulting to GitHub via `gh`) along with any linked PRD, ADR, or use case.
- Identify an observable result for each acceptance criterion before coding.
- If a criterion requires an unresolved product decision, ask the maintainer/user about that decision and continue independent, unblocked work where possible.

## 2. Preflight & Worktree
- Fetch the latest default branch (e.g., `origin/main`) and create an issue branch in a separate writable worktree (`../${project-directory-name}-worktrees/${branch-name}/` unless the repo specifies otherwise), or use the fresh issue worktree already provided for the assignment.
- Check early that the session can fetch, push, create and update a draft PR, read CI check results and logs, and delegate an independent review (where the harness supports delegation).
- If a required capability or permission is missing, diagnose it immediately and preserve whatever work can be completed locally.

## 3. Implement & Verify Criteria
- Implement the agreed behavior (preferring TDD) and run the repository's standard validation suite (lint, unit/integration tests, smoke tests).
- Exercise issue-specific acceptance criteria through their normal entry points with checked-in examples or deterministic fixtures where practical.
- When an acceptance criterion specifies a clean target or specific runtime environment, distinguish local build-host smoke tests from target-environment verification rather than conflating them.

## 4. Open Draft PR & Request Independent Review
- Push the branch and open a linked draft PR against the default branch (using a closing reference when the PR completes the issue). Record commands, observed results per acceptance criterion, and any criteria still awaiting evidence.
- When the harness supports subagents/delegation, ask a separate review agent to inspect the current PR diff against the issue. Provide:
  - Base and head revisions
  - Acceptance criteria (and relevant PRDs/ADRs)
  - Verification commands run
  - A request for concrete findings with file locations and impact

## 5. Review & CI Loop
- Track each review finding in the PR as **fixed**, **resolved with evidence**, or **deferred with a reason**. Verify repeated findings against the current diff.
- Fix demonstrated correctness issues, regressions, and material maintainability problems; diagnose CI failures directly from their logs.
- After any substantive fix, push it, rerun the relevant checks, and send the updated diff back for independent review.
- Follow CI for the current revision until all checks finish.

## 6. Readiness Gate & Handoff
- **Ready:** Mark the PR ready only once local checks and CI pass for the current revision and blocking findings are resolved. Hand back the PR link, verification evidence, and any deferred items. Merge only with explicit approval or delegation.
- **Blocked:** If a required environment, permission, or product decision is missing—or if targeted fixes stop making progress—leave the PR in draft and record:
  1. Outstanding criterion or finding
  2. Last observed result
  3. Attempted fixes
  4. Exact input needed to unblock it
  If remote PR access prevents updating the draft, include the same record in the session handoff.
