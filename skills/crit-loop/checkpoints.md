# Good and Bad Checkpoints

A checkpoint is keepable when it is a **falsifiable question** with **pass criteria defined before the work starts**. If it can't fail, it isn't a checkpoint.

## Good Checkpoints

**Journey-style**: judge the work by walking the flow, not by inspecting the file.

> GOOD: "Can a first-time user get from the invite email to a saved project without guidance?"
> Pass criteria: the walkthrough completes with no dead ends; every state on the path (empty, loading, error) exists; the user never needs information the screen doesn't give them.

Characteristics:

- Judges a journey users care about
- Answered through what the user sees and does
- Survives restyles and file reorganization
- Describes WHAT the design must deliver, not HOW it's drawn
- One question per checkpoint

## Bad Checkpoints

**Pixel-coupled checkpoints**: tied to how the work is constructed.

> BAD: "Is the card padding 16 and the header an auto-layout frame?"

Red flags:

- Inspecting layer structure or naming instead of walking the flow
- The verdict depends on how it was drawn, not what it does
- The crit flips when you restyle without a journey change
- The question describes HOW, not WHAT
- Verifying by opening the layers panel instead of using the prototype

> BAD: Verifies through the file, bypassing the experience
> "Does the error state exist as a frame in the file?"
>
> GOOD: Verifies through the journey
> "When payment fails, does the user see what went wrong and a way to retry?"

**Rubber-stamp checkpoints**: the pass criteria are derived from the design itself, so the crit passes by construction.

> BAD: Criteria restate the work
> "Does the checkout flow contain the screens we designed for checkout?"
> "Does the screen match the mock?" — when the mock *is* the screen.
>
> GOOD: Criteria come from an independent source of truth
> "A cart with 2 items at $10 and $5 shows a $15 total on the review screen" — a worked example from the spec.
> "Every error message states what went wrong and how to recover" — a heuristic agreed in the brief.
> "The returning user can reorder in under 3 steps" — the brief's user story.

Expected outcomes must come from outside the design: the brief, a user story, a usability heuristic, a worked example. Never from re-reading the design and writing down what it does.
