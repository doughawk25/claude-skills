---
name: crit-loop
description: Critique-driven design. Use when the user wants to design flows or screens crit-first, mentions "critique and revise", crits, or checkpoints, or wants user journeys validated before polish.
---

# The Crit Loop

The crit loop is critique → revise. This skill is the reference that makes that loop produce crits worth keeping: what a good checkpoint is, where checkpoints go, the anti-patterns, and the rules of the loop. Every section applies on every cycle: consult them before and during the loop, not after.

When exploring the project, read the design glossary (`CONTEXT.md` if it exists) so checkpoint names and component vocabulary match the project's design language, and respect ADRs in the area you're touching.

## What a good crit is

Crits judge behavior through what the user experiences, not how the file is constructed. The layers, frames, and tooling can change entirely; the checkpoint question shouldn't. A good checkpoint reads like a specification: "a new user can go from invite email to first saved project without help" tells you exactly what capability the design must deliver, and it survives revisions because it doesn't care about internal structure.

See [checkpoints.md](checkpoints.md) for examples and [placeholder-content.md](placeholder-content.md) for placeholder-content guidelines.

## Checkpoints: where crits go

A **checkpoint** is the agreed point where work gets critiqued: a falsifiable question with pass criteria defined before the work starts. Crits happen at checkpoints, never as drive-by opinions.

**Crit only at pre-agreed checkpoints.** Before any design work, write down the checkpoints and confirm them with the user in the brief. No crit fires at an unconfirmed checkpoint. You can't crit everything, so agreeing the checkpoints up front is how critique lands on the critical journeys and risky decisions instead of every pixel. When `implement` orchestrates a build, it runs this loop at the checkpoints agreed in the spec.

Ask: "Which user journeys matter here, and which checkpoints should we crit at?"

When agreeing checkpoints, read `CRIT-CHECKLIST.md` (workspace root, beside `CONTEXT.md`) if it exists and fold its accumulated questions into the pass criteria. Questions accumulate there from `/diagnosing-ux-issues`.

When the shape of the review surface is itself in question (how deep the component is, where the seam belongs, what the interface should expose), call the Skill tool with "design-system-architecture" for the vocabulary. It is the shared source of the module, interface, depth, seam, and adapter terms — the interface is the review surface — and it is a reference to consult, not a session to run.

> **Personas:** For a design engineer, a checkpoint may literally be a failing test or a prototype that must demo the interaction — the loop is then red → green, unchanged from TDD. For a pure designer, it's a flow walkthrough against the pass criteria. For a lead, checkpoints are the crit schedule agreed in the brief: you run the crits, others revise.

## Anti-patterns

- **Pixel-coupled**: the crit inspects spacing, color, or layer structure when the checkpoint question is the flow. The tell: the verdict flips when you restyle, but the journey hasn't changed.
- **Rubber-stamp**: the pass criteria restate what the design already does ("does the screen show the button we added?"), so the crit passes by construction and can never disagree with the work. Pass criteria must come from an independent source of truth: the brief's user story, a usability heuristic, a worked example of the journey.
- **Horizontal slicing**: polishing screen by screen while the flow is unvalidated. Screen-at-a-time polish validates _imagined_ journeys: you judge the shape of things rather than what a user can actually do, the crits go insensitive to real problems, and you commit to visual decisions before understanding the flow. Work in **vertical slices** instead: one complete end-to-end user journey → one crit → one revision → repeat, each journey a **tracer bullet** that responds to what the last crit taught you.

## Rules of the loop

- **Question before design.** State the checkpoint question and pass criteria first, then only enough design to answer them. Don't anticipate future checkpoints or add speculative screens and states.
- **One journey at a time.** One checkpoint, one crit, one minimal revision per cycle.
- **Polish is not part of the loop.** It belongs to the review stage (see the `design-review` skill), not the critique → revise cycle.
