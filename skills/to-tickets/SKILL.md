---
name: to-tickets
description: Break a design spec, brief, or the current conversation into tracer-bullet tickets — each one a complete user journey through the design — with explicit blocking edges, published to the configured tracker (edges as text in one file per ticket locally, or native blocking links on a real tracker).
disable-model-invocation: true
---

# To Tickets

Break a spec, brief, or conversation into a set of **tickets**: tracer-bullet vertical slices, each declaring the tickets that **block** it.

The issue tracker should have been provided to you (`docs/agents/issue-tracker.md`); the triage label vocabulary comes from `docs/agents/triage-labels.md`, which exists only if the triage skill is installed. If the tracker config is missing, tell the user to run `/setup-design-skills`.

## Process

### 1. Gather context

Work from whatever is already in the conversation context. If the user passes a reference (a spec path, an issue number or URL) as an argument, fetch it and read its full body and comments.

### 2. Explore the design (optional)

If you have not already explored the current design and workspace, do so: existing flows, the design system in play, the design glossary, any ADRs. Ticket titles and descriptions should use the project's glossary vocabulary, and respect ADRs in the area you're touching.

Look for opportunities to prepare the ground before the real work — tokenize a hardcoded value, promote a repeated one-off into a component — so the change itself is easy. "Make the change easy, then make the easy change."

### 3. Draft vertical slices

Break the work into **tracer bullet** tickets.

<vertical-slice-rules>

- Each slice cuts a narrow but COMPLETE user journey through the design (entry point → action → outcome), with every state along the way (empty, loading, error, success): vertical, NOT a horizontal slice of one screen or one component
- A completed slice is demoable or crit-able on its own: you can walk someone through it end to end
- Each slice is sized to fit in a single working session (a single fresh context window, if an agent builds it)
- Any ground-preparation should be done first

</vertical-slice-rules>

**Horizontal slicing is the anti-pattern.** "Polish the nav", "design all the buttons", "do every screen's empty state" — nobody can walk a journey until everything lands, so nothing can be validated until the end.

> **Personas:** what "complete" spans varies. Pure designer: entry → screens → all states, in the design file. Design engineer: the same journey, plus a working prototype wherever the interaction itself is the open question. Team lead: the journey plus its brief and its crit checkpoint.

Give each ticket its **blocking edges**: the other tickets that must complete before it can start. A ticket with no blockers can start immediately.

**Design-system migrations are the exception to vertical slicing.** A **migration** is one mechanical change (a new type scale, a retired token set, a changed component API) whose **blast radius** fans across every screen, so a single swap breaks the whole design at once and no vertical slice can land clean. Don't force it into a tracer bullet; sequence it as **expand–contract**. First expand: the new token scale or component API lands alongside the old, so nothing breaks. Then migrate the screens over in batches sized by blast radius (per flow, per surface), each batch its own ticket blocked by the expand, keeping the design coherent batch to batch because the old form still exists. Finally contract: remove the old form once no screen uses it, in a ticket blocked by every migrate batch. When even the batches can't stand coherent alone, keep the sequence but let them share a working branch or file that all block a final integrate-and-verify ticket; coherence is promised only there.

### 4. Quiz the user

Present the proposed breakdown as a numbered list. For each ticket, show:

- **Title**: short descriptive name
- **Blocked by**: which other tickets (if any) must complete first
- **What it delivers**: the end-to-end journey this ticket makes walkable

Ask the user:

- Does the granularity feel right? (too coarse / too fine)
- Are the blocking edges correct: does each ticket only depend on tickets that genuinely gate it?
- Should any tickets be merged or split further?

Iterate until the user approves the breakdown.

### 5. Publish the tickets to the configured tracker

Publish the approved tickets. **How** depends on the tracker `/setup-design-skills` configured; the tickets are the same either way, only the shape of the blocking edges changes:

- **Local files** → write one file per ticket under `.scratch/<feature-slug>/issues/<NN>-<slug>.md`, numbered from `01` in dependency order (blockers first). Each file's "Blocked by" lists the numbers/titles it depends on. Use the per-ticket file template below: one ticket per file, never a single combined file.
- **A real issue tracker (GitHub, Linear, Notion, …)** → publish one issue per ticket in dependency order (blockers first) so each ticket's blocking edges can reference real identifiers. Use the platform's native blocking / sub-issue relationship where it has one; otherwise set each ticket's "Blocked by" to the blocking issues. Apply the `ready-to-build` triage label unless instructed otherwise (no label vocabulary configured? use `ready-to-build` verbatim, or skip labeling); the tickets are grabbable by construction.

Work the **frontier**: any ticket whose blockers are all done. For a purely linear chain that means top to bottom.

Do NOT close or modify any parent issue.

<local-ticket-template>

# <NN>: <Ticket title>

**What to design:** the end-to-end journey this ticket makes walkable, from the user's perspective, not a screen-by-screen production list.

**Blocked by:** the numbers/titles of the tickets that gate this one, or "None (can start immediately)".

**Status:** ready-to-build

- [ ] Acceptance criterion 1
- [ ] Acceptance criterion 2

</local-ticket-template>

<issue-template>

## Parent

A reference to the parent issue on the tracker (if the source was an existing issue, otherwise omit this section).

## What to design

The end-to-end journey this ticket makes walkable, from the user's perspective, not screen-by-screen production work.

## Acceptance criteria

- [ ] Criterion 1
- [ ] Criterion 2

## Blocked by

- A reference to each blocking ticket, or "None (can start immediately)".

</issue-template>

In either form, avoid pinning tickets to specific frame links, layer names, or file paths: they go stale fast. Exception: if a prototype produced an artifact that encodes a decision more precisely than prose can (a state diagram, a flow map, an interaction spec, a component API sketch), inline or link it and note briefly that it came from a prototype. Trim to the decision-rich parts, not a working demo, just the important bits.
