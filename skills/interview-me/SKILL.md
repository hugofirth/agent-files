---
name: interview-me
description: >-
  Run a lightweight, structured intent-clarifying interview to build shared
  understanding before planning, writing a PRD/ADR, or implementing. Use when
  the user asks to be interviewed about an issue, project idea, or technical
  trade-off, or wants clarifying questions on their goals and intent.
---

# Interview Me

Clarify user intent, goals, constraints, and material trade-offs through a lightweight, structured conversation — avoiding exhaustive or nitty-gritty grilling.

## 1. Ground Yourself First

Before asking anything, inspect whatever context is already available:
- If the user references an issue (e.g., `#32`), fetch it (`gh issue view` or the repo's tracker).
- If working in an existing repo, briefly read relevant context (README, vault ADRs/PRDs via `relate` if available, or targeted files).
- **Never ask for facts you can read yourself.** Reserve questions strictly for user intent, priorities, constraints, and subjective trade-offs.

## 2. Conduct a Structured, Non-Exhaustive Interview

- **Plain conversation only:** Ask questions in plain markdown (do not force rigid multiple-choice UI widgets). When presenting concrete options, label them `A`, `B`, `C` (or `1`, `2`, `3`) with a brief recommendation when helpful so the user can easily say *"B, plus..."* or override.
- **Group by topic:** Ask related questions successively so the user isn't context-switching between unrelated concerns.
- **Keep turns light:** Ask 1–3 tightly related questions per turn. If the user invited a trade-off discussion (e.g., evaluating technical approaches), briefly frame the key trade-offs alongside the questions that actually separate the options.
- **Aim for "enough for a solid first attempt":** Focus on high-leverage ambiguities that materially change the direction. Do not exhaustively drill edge cases or low-level implementation details.
- **Respect truncation immediately:** If the user signals they've given enough detail on a topic (e.g., *"that's enough on X, let's move on"*), stop drilling into X right away, note X (and any reasonable working assumption) as intentionally truncated, and move cleanly to the next topic.

## 3. Shared-Understanding Checkpoint

Once a reasonable set of topics has been covered — or when the user indicates they're ready to wrap up — present a concise summary with three explicit sections:

1. **Shared understanding:** Agreed goals, scope, constraints, and key decisions.
2. **Truncated / lower-detail areas:** Topics the user chose to cut short, noting the level of detail or working assumption left in place.
3. **Remaining open questions:** Only genuinely important unresolved items (omit if none).

Ask whether this matches their intent and whether they want to revisit any truncated/open areas or leave them as-is.

## 4. Next-Step Handoff

Once the user confirms alignment:
- **If the user already stated the target upfront** (e.g., *"interview me before writing a PRD"*), confirm and proceed directly into that workflow.
- **Otherwise, ask what to do with the accrued context**, offering concrete options:
  - **Write a PRD** (`write-prd`) and derive Acceptance Criteria for a linked issue
  - **Write an ADR** (`write-adr`)
  - **Make a plan** (lightweight plan, or proposed issues and milestones)
  - **Execute directly** (if the task turned out small enough that formal artifacts are overkill)
  - **Stop here** (keep the shared understanding in-session)
