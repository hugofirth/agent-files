---
name: write-prd
description: >-
  Create or update a repo-resident Product Requirements Document (PRD) in
  docs/prd/ using Relate-compatible canonical YAML frontmatter. Use when
  defining product strategy, user intent, mock docs, user stories, and core
  requirements ("The What & Why") for a feature or initiative.
---

# Write PRD

Create or update a Product Requirements Document in `docs/prd/` using a plain-markdown, Relate-compatible vault format.

## 1. Check Existing Context First

Before writing a new PRD:
- Check whether the repository already has its own PRD convention. If so, follow it. Otherwise, use `docs/prd/`.
- Search existing PRDs and ADRs to avoid duplicating or contradicting prior product intent. If `relate` is on `PATH` and `docs/` is a vault, query it via `relate`; otherwise search `docs/` with standard text tools.
- Pick the next four-digit zero-padded number (`highest existing prefix + 1`, starting at `0001`). Never reuse a number.

## 2. Filename & Canonical Frontmatter

Write one PRD per file at `docs/prd/NNNN-short-kebab-slug.md`.

Use the Relate markdown-vault codec's canonical key order so a vault checkpoint never rewrites hand-authored files:
1. `type: prd` first
2. Property keys in alphabetical order (omit optional keys when absent)
3. Relationship keys (`REFERENCES`, `SUPERSEDES`) in alphabetical order, omitted when empty

```markdown
---
type: prd
date: YYYY-MM-DD
issue: "#123"
name: NNNN-short-kebab-slug
status: in_progress
tags:
  - auth
  - onboarding
title: The product capability in one line
REFERENCES:
  - "[[adr/0001-related-decision]]"
---

# NNNN: The product capability in one line

## Overview / Mock Docs
```

### Field Rules
- **`type`** (required): Always `prd`.
- **`name`** (required): Exact filename stem (`NNNN-short-kebab-slug`). Must match the filename.
- **`status`** (required): `in_progress`, `abandoned`, or `implemented`.
- **`title`** (required): Concise one-line summary of the capability or goal.
- **`issue`** (recommended): Link or ID of the tracking Issue (e.g., `"#123"` or `"PROJ-42"`).
- **`tags`** (recommended): Sorted kebab-case topic labels. Prefer tags already used in `docs/`.
- **`date`** (optional): Date created or last materially updated (`YYYY-MM-DD`).
- **`REFERENCES` / `SUPERSEDES`** (optional): Quoted full-form wikilinks (e.g., `"[[prd/NNNN-slug]]"`, `"[[adr/NNNN-slug]]"`), sorted and unique. Include only when non-empty.
- **No duplicated metadata**: Keep status, issue link, date, and edges in frontmatter only — never repeat them in the body.

## 3. Body Structure

Keep PRDs focused on **The What & Why** — product intuition, user value, and success criteria. Put technical trade-offs and rollout plans in an ADR (`write-adr`), not here.

Use this section order:
1. **`## Overview / Mock Docs`** — A short Press Release, mock README/CLI snippet, or mock user-facing doc that makes the intended experience concrete and intuitive.
2. **`## User Stories`** — Concise stories capturing who benefits and what outcome they achieve.
3. **`## Core Requirements`** — A minimal, clear set of must-have requirements (avoid bloated wishlists).
4. **`## Non-Goals`** (optional) — Explicit boundaries to prevent scope creep.

### Linking Rules
- Cite other PRDs as `[PRD-NNNN](./NNNN-slug.md)` and ADRs as `[ADR-NNNN](../adr/NNNN-slug.md)` in prose.
- Mirror every cited vault doc in frontmatter under `REFERENCES:` (or `SUPERSEDES:`) as `"[[prd/NNNN-slug]]"` or `"[[adr/NNNN-slug]]"`.

## 4. Lifecycle & Handoff to Issues

- Start new PRDs with `status: in_progress`.
- Once the PRD is agreed/merged, derive concrete **Acceptance Criteria** from the Core Requirements and add them to the linked tracking Issue (confirm before mutating remote issues if doing a batch).
- When implementation merges, update `status: implemented`. If the initiative is dropped, set `status: abandoned`.

## 5. Verification

Before finishing, verify:
- Filename stem matches frontmatter `name:` exactly.
- Frontmatter keys follow canonical order (`type` → sorted properties → sorted relationships) and YAML parses cleanly.
- Tracking `issue:` is populated when an issue exists.
- Requirements stay product-focused (no standalone technical design or implementation spec).
- No duplicate `NNNN` prefix exists in `docs/prd/`.
