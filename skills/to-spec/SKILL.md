---
name: to-spec
description: "Turn the current conversation into a design spec and publish it wherever the project's specs live: no interview, just synthesis of what you've already discussed — problem, user stories, every state, accessibility, copy, measurement."
disable-model-invocation: true
---

This skill takes the current conversation and project understanding and produces a design spec. Do NOT interview the user; just synthesize what you already know.

Where specs live should have been provided to you (from `docs/agents/issue-tracker.md`); the triage label vocabulary comes from `docs/agents/triage-labels.md`, which exists only if the triage skill is installed. If the specs location is missing, tell the user to run `/setup-design-skills`.

## Process

1. Explore the workspace to understand the current state of the design, if you haven't already. Use the project's design language glossary throughout the spec, and respect any ADRs in the area you're touching.

2. Sketch out the component and flow boundaries at which the design will be critiqued — the checkpoints `crit-loop` will use. Existing boundaries (established components, existing flows) should be preferred to new ones. Use the highest boundary possible: crit the journey before the screen, the screen before the widget. The fewer boundaries across the design, the better - the ideal number is one.

Check with the user that these boundaries match their expectations.

> **Personas:** for a design engineer, a boundary is usually a component API or route; for a pure product designer, a Figma component or flow page; for a lead, a checkpoint someone can be asked to bring work to.

3. Write the spec using the template below, then publish it wherever the project's specs live. Apply the `ready-to-build` triage label - no need for additional triage. No label vocabulary configured? Use `ready-to-build` verbatim as the label, or skip labeling - don't send the user back to `/setup-design-skills` just for labels.

<spec-template>

## Problem Statement

The problem that the user is facing, from the user's perspective.

## Solution

The solution to the problem, from the user's perspective.

## User Stories

A LONG, numbered list of user stories. Each user story should be in the format of:

1. As an <actor>, I want a <feature>, so that <benefit>

<user-story-example>
1. As a mobile bank customer, I want to see balance on my accounts, so that I can make better informed decisions about my spending
</user-story-example>

This list of user stories should be extremely extensive and cover all aspects of the feature.

## States

Every state the design must handle, per screen or component touched. Cover ALL of:

- Empty - first use, no data yet, nothing to show
- Loading - what holds the space, what's interactive meanwhile
- Error - what went wrong, how the user recovers
- Edge - zero/one/many, long content and truncation, offline, permissions denied, slow connections

A state with no answer in the spec is a state someone will improvise later.

## Accessibility

The accessibility decisions that were made. Include:

- Keyboard and focus order through the flow
- What screen readers announce, and in what order
- Contrast and touch-target constraints beyond the design system's defaults
- Motion: what animates, and what happens under reduced motion

## Content & Copy

Constraints on the words. Include:

- Terminology - use the design language glossary, flag anything new
- Voice and tone for this surface
- Length limits and truncation rules
- Localization concerns, if any

## Component & Flow Boundaries

The boundaries agreed in step 2 - the checkpoints `crit-loop` will use. This can include:

- The flows and screens that will be created/modified
- Which existing design-system components are used, and which are new
- Interaction decisions (what happens on tap, drag, submit)
- Token and pattern decisions
- Clarifications from the designer

Do NOT include specific file names, layer names, or pixel values. They may end up being outdated very quickly.

Exception: if a prototype produced an artifact that encodes a decision more precisely than prose can (a state machine, a flow diagram, an interaction timing), inline it within the relevant decision and note briefly that it came from a prototype. Trim to the decision-rich parts, not a working demo, just the important bits.

## Measurement

How success is measured. Include:

- The signal that says the design worked (task completion, adoption, fewer support tickets)
- The usability check that validates it (test task, recording review, analytics segment)
- What number or observation would trigger a revisit

## Out of Scope

A description of the things that are out of scope for this spec.

## Further Notes

Any further notes about the feature.

</spec-template>
