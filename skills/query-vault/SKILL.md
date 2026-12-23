---
name: query-vault
description: >-
  Query a repository's markdown vault (e.g., docs/ or <component>/docs/ with
  ADRs, PRDs, and optional ontology.yaml) using the relate CLI via a safe
  throwaway /tmp copy. Use when exploring structured docs in a repo where
  relate is installed on PATH.
---

# Query a Markdown Vault with `relate`

Query a repository's markdown vault without mutating the tracked directory.

## 1. Locate the Target Vault
- Identify the relevant vault directory—either repo-root `docs/` or a component-scoped `<component>/docs/` in monorepos.
- Verify `relate` is on `PATH`. If not, fall back to plain-text filename/grep search.

## 2. Bootstrap a Throwaway `/tmp` Copy
- **Never** bootstrap a tracked `docs/` directory in place (a writable open creates a `.relate/` sidecar and checkpoints state).
- Copy the target vault directory to a unique throwaway directory in `/tmp` once per session (so concurrent sessions don't collide), bootstrap it with `--snapshot-format markdown`, and run all subsequent queries with `--read-only --mode jsonl`:

```bash
VAULT="$(mktemp -d /tmp/relate-vault.XXXXXX)" && cp -R path/to/docs/. "$VAULT/" && \
  relate query --database "$VAULT" --snapshot-format markdown "RETURN 1"
```

## 3. Query Titles & Metadata First
- Query for relevant document names, titles, and frontmatter properties (`status`, `area`, `tags`) first, and only read matching source files in full:

```bash
relate query --read-only --database "$VAULT" --mode jsonl \
  "MATCH (a:adr) WHERE a.status = 'accepted' RETURN a.name, a.title ORDER BY a.name"
```

- Traverse `REFERENCES` / `SUPERSEDES` edges to follow decision history, or run fulltext search (`CALL db.index.fulltext.queryNodes(...)`) when `ontology.yaml` defines fulltext indexes.
