---
name: write-adr
description: >-
  Create, update, or supersede an Architecture Decision Record (ADR) in
  docs/adr/ using the Relate markdown-vault naming, canonical YAML frontmatter,
  and wikilink edge conventions. Use when recording a durable architectural or
  strategic decision, or superseding an existing ADR.
---

# Write ADR

Create or supersede an Architecture Decision Record in `docs/adr/` using a plain-markdown, Relate-compatible vault format.

## 1. Check Existing Context First

Before writing a new ADR:
- Check whether the repository (or the target component in a monorepo, e.g., `<component>/docs/adr/`) already has its own ADR convention (directory, numbering, frontmatter). If so, follow it; the layout in Section 2 applies when no repo/component convention exists.
- Search existing ADRs and relevant PRDs in the target vault to avoid duplicating or contradicting prior decisions or product intent. Query titles/metadata first (`query-vault` if `relate` is on `PATH`, otherwise a filename/grep scan), and open only the relevant files in full.
- When using the default layout, pick the next four-digit zero-padded number in the target `docs/adr/` directory (`highest existing prefix + 1`, starting at `0001`). Never reuse a number; when working in parallel waves, confirm the assigned number with the orchestrator to avoid collisions.

## 2. Filename & Canonical Frontmatter (Default Layout)

When the repository has no existing ADR convention, write one decision per file at `docs/adr/NNNN-short-kebab-slug.md`.

Use the Relate markdown-vault codec's canonical key order so a vault checkpoint never rewrites hand-authored files:
1. `type: adr` first
2. Property keys in alphabetical order (omit optional keys when absent)
3. Relationship keys (`REFERENCES`, `SUPERSEDES`) in alphabetical order, omitted when empty

```markdown
---
type: adr
area: engine
date: YYYY-MM-DD
deciders: maintainers
issue: "#123"
name: NNNN-short-kebab-slug
status: proposed
status_note: in part by [ADR-NNNN](./NNNN-slug.md)
tags:
  - storage
  - wal
title: The decision in one line
REFERENCES:
  - "[[adr/NNNN-slug]]"
  - "[[prd/NNNN-slug]]"
SUPERSEDES:
  - "[[adr/NNNN-slug]]"
---

# NNNN: The decision in one line

## Context
```

### Field Rules
- **`type`** (required): Always `adr`.
- **`name`** (required): Exact filename stem (`NNNN-short-kebab-slug`). Must match the filename.
- **`status`** (required): `proposed`, `accepted`, `rejected`, `implemented`, or `superseded`. Put qualifiers (e.g., partial supersession) in `status_note`.
- **`title`** (required): Concise one-line summary of the decision.
- **`tags`** (recommended): Sorted kebab-case topic labels. Prefer tags already used in `docs/` to avoid near-duplicates.
- **`area`, `date`, `deciders`, `issue`, `status_note`** (optional): Include only when relevant; if the repo defines an `area` vocabulary, use it.
- **`REFERENCES` / `SUPERSEDES`** (optional): Quoted full-form wikilinks (`"[[adr/NNNN-slug]]"`, or `"[[prd/NNNN-slug]]"` when tied to a PRD), sorted and unique. Include only when non-empty.
- **No duplicated metadata**: Keep status, date, deciders, issue link, and edges in frontmatter only — never repeat them in the body.

## 3. Body Structure & Linking

Use this section order:
1. **`## Context`** — The problem, forces, and constraints motivating the decision.
2. **`## Decision`** — The architectural choice and its shape.
3. **`## Alternatives considered`** — Bullet list of real alternatives, each ending with the reason it was rejected.
4. **`## Consequences`** — Trade-offs, follow-on work, and constraints introduced.
5. **`## Rollout / Implementation Notes`** (optional) — Lightweight tactical rollout plan, migration sequencing, or key touchpoints (replaces standalone prose "technical spec" or "blueprint" docs).

### Linking Rules
- Cite other ADRs in prose as `[ADR-NNNN](./NNNN-slug.md)` and PRDs as `[PRD-NNNN](../prd/NNNN-slug.md)`.
- Mirror every cited vault doc in frontmatter under `REFERENCES:` (or `SUPERSEDES:` if replacing an ADR) as `"[[adr/NNNN-slug]]"` or `"[[prd/NNNN-slug]]"`.

### Writing Guidance
- Focus on the *why*, architectural trade-offs, and tactical shape. Put product intent, user stories, and core requirements in a PRD (`write-prd`), not here.
- Lightweight rollout/implementation notes are welcome; keep out full code dumps, config dumps, and line-by-line file inventories (put formal interfaces in executable schemas/tests).
- An ADR may be reviewed in its own PR before implementation or evolve alongside the feature PR.

## 4. Lifecycle Transitions & Superseding

- **Status transitions**: Update `status:` cleanly as work progresses (`proposed` → `accepted` or `rejected` when a standalone ADR PR merges; `accepted` → `implemented` in the **implementing PR**). Status-only transitions do not count as rewriting an accepted ADR.
- **Superseding**: Do not rewrite the decision prose of an accepted/implemented ADR. When a decision changes:
  1. Create a new ADR listing the replaced file under `SUPERSEDES:`.
  2. In the old ADR, update `status: superseded` (and `status_note` if partial), add `"[[adr/NNNN-slug]]"` to `REFERENCES:`, and append a brief `## Later references` section linking to `[ADR-NNNN](./NNNN-slug.md)`.

## 5. Verification

Before finishing, verify (applying the vault rules below when using the default layout):
- Filename stem matches frontmatter `name:` exactly.
- Frontmatter keys follow canonical order (`type` → sorted properties → sorted relationships) and YAML parses cleanly.
- Every `[ADR-NNNN](./NNNN-slug.md)` and `[PRD-NNNN](../prd/NNNN-slug.md)` mention in the body has a matching `"[[adr/NNNN-slug]]"` or `"[[prd/NNNN-slug]]"` entry in `REFERENCES:` or `SUPERSEDES:`.
- No duplicate `NNNN` prefix exists in `docs/adr/`.
