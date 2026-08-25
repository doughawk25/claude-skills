---
name: design-review
description: "Review a design revision along two axes: Standards (does it follow the design system's documented conventions — tokens, components, spacing, type, accessibility — plus a usability-heuristic baseline?) and Spec (does it answer the brief it originated from?). Runs both reviews in parallel sub-agents and reports them side by side. Use when the user wants to review a revision, a prototype, a flow, work-in-progress screens, or asks to \"review this against the brief\"."
---

Two-axis review of a design revision against two fixed points: the **design system** and the **brief**.

- **Standards**: does the revision conform to this workspace's documented design-system conventions?
- **Spec**: does the revision faithfully answer the originating brief / ticket?

Both axes run as **parallel sub-agents** so they don't pollute each other's context, then this skill aggregates their findings.

Reviewing a front-end code change instead of a design artifact? Use `/frontend-code-review`. This skill is for a design artifact — a Figma file, prototype, or throwaway coded prototype judged against a brief; `/frontend-code-review` is for a branch, PR, or diff judged against repo conventions and a spec or ticket.

The issue tracker should have been provided to you. If `docs/agents/issue-tracker.md` is missing, tell the user to run `/setup-design-skills`.

## Process

### 1. Pin the revision

Whatever the user is asking to review (a Figma file or set of frames, a prototype link, a coded-prototype branch, a spec doc with screens attached). If they didn't specify one, ask for it. Also pin what it's measured against: the brief, plus the prior revision if one exists — reviewing "what changed since the last crit" beats re-reviewing everything.

Before going further, confirm the revision is reachable (the file opens, the link resolves, the branch exists) and non-empty. A dead link or blank file should fail here, not inside two parallel sub-agents.

> **Personas:** For a design engineer reviewing a coded prototype, the revision is a branch — pin it with `git diff <fixed-point>...HEAD` against the branch point, and the Standards axis also checks tokens in code — the same hardcoded-value and off-system-component smells `frontend-code-review`'s baseline names.

### 2. Identify the brief source

Look for the originating brief, in this order:

1. Ticket references in the revision's title, description, or crit record, fetched via the workflow in `docs/agents/issue-tracker.md`.
2. A path or link the user passed as an argument.
3. A brief under `docs/`, `specs/`, or `.scratch/` matching the flow or feature name.
4. If nothing is found, ask the user where the brief is. If they say there isn't one, the **Spec** sub-agent will skip and report "no brief available" — and the work is a candidate for `needs-brief` triage.

### 3. Identify the standards sources

Anything in the workspace that documents how design should be done: the design system's token, component, spacing, and type conventions, accessibility requirements, plus pattern docs. Review through the **documented component and pattern surface** — the interface is the review surface. Critique what a screen composes and how, not how a component is built internally; internal construction is `design-system-architecture`'s business, and its criteria (depth, seams, adapters) are where component-level findings should point.

> **In this setup:** `design-system-guardrails` is the enforcement layer for these conventions — the Standards axis checks what it checks: only existing components and tokens, gaps flagged rather than invented.

On top of whatever the workspace documents, the Standards axis always carries the **heuristic baseline** below: Nielsen's ten usability heuristics, which apply even when a workspace documents nothing. Two rules bind it:

- **The system overrides.** A documented design-system convention always wins; where it endorses something the baseline would flag, suppress the finding.
- **Always a judgement call.** Each heuristic is a labelled concern ("possible recall burden"), never a hard violation. Skip anything the system's tooling already enforces.

Each heuristic reads *what it is* → *how to fix*; match it against the revision:

- **Visibility of system status**: the user can't tell what's happening — no loading, saving, progress, or selection state. → show state where the action happened, within a beat of it happening.
- **Match with the real world**: labels or flows follow internal jargon instead of the user's words and order. → rename to the user's vocabulary; sequence steps the way the task happens in life.
- **User control and freedom**: no way out — actions without undo, flows without back, modals without escape. → add the exit; make destructive steps reversible or confirmed.
- **Consistency and standards**: the same thing looks or behaves differently across screens, or breaks platform convention. → converge on one pattern; prefer the platform's.
- **Error prevention**: the design makes the mistake easy — ambiguous defaults, adjacent destructive actions, free-text where constraints exist. → constrain input, separate dangerous targets, confirm the irreversible.
- **Recognition rather than recall**: the user must remember something from a previous screen to act on this one. → carry the context forward; show options instead of demanding they be recalled.
- **Flexibility and efficiency**: frequent tasks take the same long path every time, with no accelerators for experienced users. → add shortcuts, defaults, and bulk paths that novices can ignore.
- **Aesthetic and minimalist design**: the screen carries content that competes with the task — decoration, rarely-needed info, duplicate affordances. → cut or demote everything the current task doesn't need.
- **Recover from errors**: error states blame, use codes, or dead-end. → say what happened in plain words and offer the next step.
- **Help and documentation**: the task needs explanation but none exists where it's needed. → put the help in the flow, at the step that needs it, searchable elsewhere.

### 4. Spawn both sub-agents in parallel

**Standards sub-agent prompt** should include:

- The pinned revision (file, frames, link, or branch) and prior revision if any.
- The list of standards-source docs you found in step 3, **plus the heuristic baseline from step 3** pasted in full (the sub-agent has no other access to it).
- The brief: "Report, per screen/frame where relevant, (a) every place the revision violates a documented convention: cite the source (doc + the rule) — off-token colors, non-system components, spacing and type drift, accessibility failures (contrast, target size, focus order, labels); and (b) any baseline heuristic concern you spot: name it and point at the screen. Review through the documented component/pattern surface, not internal construction. Distinguish hard violations from judgement calls: documented-convention breaches can be hard, but heuristic findings are always judgement calls, and a documented convention overrides the baseline. Skip anything tooling enforces. Under 400 words."

**Spec sub-agent prompt** should include:

- The pinned revision and prior revision if any.
- The path or fetched contents of the brief.
- The brief: "Report: (a) requirements the brief asked for that are missing or partial — including states it implies (empty, loading, error); (b) design in the revision that wasn't asked for (scope creep); (c) requirements that look addressed but where the design solves them wrong. Quote the brief line for each finding. Under 400 words."

If the brief is missing, skip the Spec sub-agent and note this in the final report.

### 5. Aggregate

Present the two reports under `## Standards` and `## Spec` headings, verbatim or lightly cleaned. Do **not** merge or rerank findings, because the two axes are deliberately separate (see _Why two axes_).

End with a one-line summary: total findings per axis, and the worst issue _within each axis_ (if any). Don't pick a single winner across axes: that's the reranking the separation exists to prevent.

## Why two axes

A revision can pass one axis and fail the other:

- A design that uses every token correctly but answers the wrong problem → **Standards pass, Spec fail.**
- A design that nails the brief but invents components and off-system styles → **Spec pass, Standards fail.**

Reporting them separately stops one axis from masking the other.
