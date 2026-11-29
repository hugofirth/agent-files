---
name: workshop-an-idea
description: >-
  Workshop an early-stage project or feature idea from an elevator pitch:
  briefly clarify intent and success/failure criteria, optionally run web
  research via a capable subagent, critique pros/cons/competitors and cheap
  stress-tests, then route into lightweight issues/milestones or an Obsidian /
  scratch write-up. Do not use for implementation planning of an already
  scoped issue.
---

# Workshop an Idea

Pressure-test an early-stage idea from an elevator pitch into clear success/failure benchmarks, honest trade-offs, cheap stress-tests, and concrete next steps.

## 1. Quick Clarification (Max 1–2 Rounds)

- If inside an existing repo, briefly read `README.md` and query relevant ADR/PRD titles first (`relate` if available, otherwise filename/grep scan), opening only directly relevant docs before asking anything.
- Use the `interview-me` style — plain conversation, grouped questions, labeled options (`A`/`B`/`C`) when helpful — strictly capped at **1–2 rounds max**. Keep it light and fast.
- Explicitly surface **"What does success look like?"** and **"What does failure look like?"** (propose concrete strawman benchmarks for the user to react to if they haven't stated them yet).

## 2. Offer Research (Capable Subagent)

Before writing the critique, **offer** to research prior art, competitors, and known failure modes in a subagent — unless the user already asked for research (proceed directly) or opted out (skip directly):
- If the user accepts, delegate to a **competent/high-capability model** (inherit the main model or stronger — **never** a lightweight/flash model) with web search enabled. If the harness's subagents lack web access, run the web searches directly instead.
- Brief the researcher to return a **crisp, skeptical 1-page brief** (not a sprawling essay) covering:
  - Closest competitors, existing OSS projects, and alternative approaches that solve the same goal
  - Common pitfalls, failure modes, or reasons similar efforts stalled
  - Concrete ways to cheaply validate or falsify the idea

## 3. Present the Workshop Readout

Keep the readout concise, direct, and constructively skeptical (actively look for real reasons the idea could fail, not polite caveats):

1. **Success & Failure Signals:** Simple, concrete benchmarks to measure against if pursued.
2. **Pros:** What makes the idea genuinely compelling or differentiated.
3. **Cons & Risks:** Strongest counter-arguments, hidden complexity, and failure modes.
4. **Competitors & Prior Art:** Similar tools, projects, or alternative ways people already solve this goal.
5. **Cheap Stress-Tests:** Fastest, lowest-cost way to test the riskiest assumption or failure signal (a time-boxed spike if inside an existing project; a thin vertical-slice MVP or prototype if a standalone project).

## 4. Alignment Check

Explicitly ask:
- *"Did I accurately understand your idea, and was this readout helpful?"*
- If something was misunderstood, re-align briefly and redo the affected part of the readout (re-running targeted research only if needed) before moving on.

## 5. Next-Step Handoff

Once the user confirms the readout was helpful and accurate:
- **If the user already stated their desired output upfront**, confirm and proceed directly.
- **Otherwise**, ask what they want to do next:
  - **Existing project — seed issues/milestone:** Draft 1–N lightweight issues (and optionally a milestone) for itemized batch approval before touching the tracker.
  - **Fresh project — roadmap + Milestone 1:** Draft a set of milestones and populate the **first milestone** with lightweight issues for itemized batch approval.
    - *Keep issues lean:* 1–3 short paragraphs per issue (problem statement, hypothesis, and rough intent) — **not** full PRDs or Acceptance Criteria (those are authored later via `write-prd` when an issue is picked up).
  - **Obsidian / scratch write-up:** Produce a clean markdown write-up of the idea, success/failure criteria, critique, and stress-test plan and save it either:
    - Into the root of the user's Obsidian vault if Obsidian's CLI (`obsidian` / `obsidian-cli`) is on `PATH` (check `--help` for the exact create command; dump in the vault root so the user can file it later), **or**
    - To a scratch/notes path outside tracked repo docs (avoid adding standalone prose idea docs to an existing repo—use lightweight issues or `write-prd` there instead).
  - **Park or drop it:** Totally valid outcome — stop cleanly with no artifacts created.
