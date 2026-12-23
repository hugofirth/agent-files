# Software Factory Workflow

Reference model for taking an idea from pitch to demo and production readiness using the skills and rules in this repository.

- **Rectangles** = artifacts or states
- **Diamonds** = activities or decision gates

## Full Loop

Use for new products, substantial features, or anything headed toward production.

```mermaid
flowchart TD
    idea["Idea"] --> workshop_idea{"Workshop the idea"}
    workshop_idea --> refined["Refined Idea"]
    refined --> agree_mvp{"Agree MVP"}
    agree_mvp --> mvp_scope["MVP scope"]
    mvp_scope --> make_plan{"Make a plan"}
    make_plan --> skeletons["Issues / Milestone skeletons"]
    skeletons --> workshop_ms{"Workshop milestone"}

    workshop_ms --> demo_design["Demo design"]
    workshop_ms --> docs["PRDs and ADRs where needed"]

    docs --> work_ms{"Work on a Milestone"}
    docs --> work_issue{"Work on an issue"}
    work_ms <--> work_issue

    work_issue --> prs["PR(s)"]

    demo_design --> integrate{"Integrate PRs (produce demo)"}
    prs --> integrate

    integrate --> demo["Demo"]
    demo -->|Pass| done["Completed issue or Milestone"]
    demo -->|Feedback| refine["Refine existing issues or add new issues"]

    refine --> work_issue
    refine --> work_ms

    done --> audit{"Production ready audit"}
    audit -.->|Urgent issues| work_ms
    audit -.->|Deferred issues| mvp_complete["MVP Complete milestone"]
```

## Lightweight Loop

Use for spikes, prototypes, small tools, or well-bounded changes where full MVP framing and a production-readiness audit would be overkill.

```mermaid
flowchart TD
    idea["Idea"] --> workshop_idea{"Workshop the idea"}
    workshop_idea --> skeletons["Issues / Milestone skeletons"]
    skeletons --> workshop_ms{"Workshop milestone"}

    workshop_ms --> demo_design["Demo design"]
    workshop_ms --> docs["PRDs and ADRs where needed"]

    docs --> work_ms{"Work on a Milestone"}
    docs --> work_issue{"Work on an issue"}
    work_ms <--> work_issue

    work_issue --> prs["PR(s)"]

    demo_design --> integrate{"Integrate PRs (produce demo)"}
    prs --> integrate

    integrate --> demo["Demo"]
    demo -->|Pass| done["Completed issue or Milestone"]
    demo -->|Feedback| refine["Refine existing issues or add new issues"]

    refine --> work_issue
    refine --> work_ms
```

## Workflow Notes

Standing rules (revisiting stale PRDs/ADRs, `post-MVP` scope-creep guardrails, right-sizing artifacts/questions, single-milestone focus, and *show, don't tell*) live in [`AGENTS.md`](AGENTS.md). Workflow-specific conventions:

- **Demo design home:** Record the agreed **Demo design** in the **milestone description** (or the issue body for standalone single-issue work) during `Workshop milestone` so it stays inside the four-artifact model.
- **Milestone integration branch:** `work-on-milestone` converges parallel waves on a milestone integration branch (`milestone/<slug>`), with the orchestrator running independent reviews and opening the final milestone PR (`Closes #...`) against the default branch.
- **Production-ready audit (Full loop):** Cover **security**, **performance**, **fitness (vs. MVP)**, and **documentation**. Fix small items inline; otherwise file issues—attaching urgent items to the current milestone and deferring non-urgent hardening to an `MVP Complete` milestone.

## Skill Mapping

| Stage | Skill / Rule |
|---|---|
| Workshop the idea | [`workshop-an-idea`](skills/workshop-an-idea/SKILL.md) |
| Agree MVP / Make a plan | Default model + [`AGENTS.md`](AGENTS.md) batch-approval rules |
| Workshop milestone | [`interview-me`](skills/interview-me/SKILL.md), [`write-prd`](skills/write-prd/SKILL.md), [`write-adr`](skills/write-adr/SKILL.md) |
| Work on an issue | [`work-on-issue`](skills/work-on-issue/SKILL.md) |
| Work on a milestone | [`work-on-milestone`](skills/work-on-milestone/SKILL.md) |
| Production ready audit | Default model + checklist above (candidate for a dedicated skill once battle-tested) |
| Tricky bugs / regressions | [`diagnosing-bugs`](skills/diagnosing-bugs/SKILL.md) |
| Querying markdown vaults | [`query-vault`](skills/query-vault/SKILL.md) |
