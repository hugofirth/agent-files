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

## Guidance

- **Don't be a slave to process:** If a technical decision turns out to be based on a faulty assumption or conflicts with another decision, produce a new ADR or supersede the existing one. Likewise, if a PRD's requirements are unclear or conflict with an ADR or another PRD, surface it at any stage with a PR proposing the update.
- **Guard against MVP scope creep:** Be skeptical of expanding active PRDs. If something isn't needed for MVP, create a tentative issue and link it to a `post-MVP` milestone instead.
- **Right-size artifacts:** Not every issue needs both a PRD and an ADR—some need only one, and well-defined mechanical work needs neither.
- **Single-issue vs. milestone execution:**
  - When asked to work a single issue (by name, number, or "next" inferred from context), use [`work-on-issue`](skills/work-on-issue/SKILL.md).
  - When asked to work a milestone, use [`work-on-milestone`](skills/work-on-milestone/SKILL.md) to plan parallelizable waves and delegate each issue to a sub-agent running `work-on-issue`.
- **One milestone at a time:** Be suspicious of working multiple milestones in parallel. Define each milestone by what we can *show* at the end and focus on converging one milestone before starting the next.
- **Show, don't tell:** Make progress tangible. Prefer actual demos (a command to run, or a launched local web UI); when working on something without traditional UX, accompany PRs with concrete examples and diagrams (Mermaid or Excalidraw). Don't hesitate to ask for or propose a diagram.
- **Avoid infinite upfront questions:** Move forward with partial context when reasonable and file a follow-up clarification issue that must be resolved before the milestone wraps up.
- **Production-ready audit (Full loop):** Cover **security**, **performance**, **fitness (vs. MVP)**, and **documentation**. Fix small items inline; otherwise file issues—attaching urgent items to the current milestone and deferring non-urgent hardening to an `MVP Complete` milestone.

## Skill Mapping

| Stage | Skill / Rule |
|---|---|
| Workshop the idea | [`workshop-an-idea`](skills/workshop-an-idea/SKILL.md) |
| Agree MVP / Make a plan | Default model + [`AGENTS.md`](AGENTS.md) batch-approval rules |
| Workshop milestone | [`interview-me`](skills/interview-me/SKILL.md), [`write-prd`](skills/write-prd/SKILL.md), [`write-adr`](skills/write-adr/SKILL.md) |
| Work on an issue | [`work-on-issue`](skills/work-on-issue/SKILL.md) |
| Work on a milestone | [`work-on-milestone`](skills/work-on-milestone/SKILL.md) |
| Tricky bugs / regressions | [`diagnosing-bugs`](skills/diagnosing-bugs/SKILL.md) |
