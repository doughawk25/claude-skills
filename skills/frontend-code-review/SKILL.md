---
name: frontend-code-review
description: "Review a front-end code change along two axes: Standards (this repo's documented conventions plus a front-end baseline — component structure, design-token usage vs hardcoded values, accessibility in code, responsive behavior, state-management smells) and Spec (does the code match the originating spec or ticket?). Runs both reviews in parallel sub-agents and reports them side by side. Use when a design engineer wants to review a branch, a PR, work-in-progress front-end code, or asks to \"review this code against the design system.\""
---

Two-axis review of a front-end code diff between `HEAD` and a fixed point the user supplies:

- **Standards**: does the code conform to this repo's documented conventions plus a front-end baseline?
- **Spec**: does the code faithfully implement the originating spec or ticket?

Both axes run as **parallel sub-agents** so they don't pollute each other's context, then this skill aggregates their findings.

Revising a design artifact — a Figma file, prototype, or throwaway coded prototype judged against a brief — instead of a code change? Use `/design-review`. This skill is for a front-end code change: a branch, PR, or diff judged against repo conventions and a spec or ticket.

The issue tracker should have been provided to you. If `docs/agents/issue-tracker.md` is missing, tell the user to run `/setup-design-skills`.

## Process

### 1. Pin the fixed point

Whatever the user said is the fixed point (a commit SHA, branch name, tag, `main`, `HEAD~5`, etc.). If they didn't specify one, ask for it.

Capture the diff command once: `git diff <fixed-point>...HEAD` (three-dot, so the comparison is against the merge-base). Also note the list of commits via `git log <fixed-point>..HEAD --oneline`.

Before going further, confirm the fixed point resolves (`git rev-parse <fixed-point>`) and the diff is non-empty. A bad ref or empty diff should fail here, not inside two parallel sub-agents.

> **In this setup:** `design-system-guardrails` is the enforcement layer for tokens and components in code — the Standards axis checks what it checks: only existing design-system tokens and components, hardcoded values and off-system components flagged rather than allowed.

### 2. Identify the spec source

Look for the originating spec or ticket, in this order:

1. Ticket references in the commit messages (`#123`, `Closes #45`, GitLab `!67`, etc.), fetched via the workflow in `docs/agents/issue-tracker.md`.
2. A path the user passed as an argument.
3. A spec file under `docs/`, `specs/`, or `.scratch/` matching the branch name or feature.
4. If nothing is found, ask the user where the spec is. If they say there isn't one, the **Spec** sub-agent will skip and report "no spec available".

### 3. Identify the standards sources

Anything in the repo that documents how front-end code should be written, such as `CODING_STANDARDS.md`, `CONTRIBUTING.md`, or a component-library README.

On top of whatever the repo documents, the Standards axis always carries the **front-end baseline** below: a fixed set of smells that applies even when a repo documents nothing. Two rules bind it:

- **The repo overrides.** A documented repo standard always wins; where it endorses something the baseline would flag, suppress the smell.
- **Always a judgement call.** Each smell is a labelled heuristic, never a hard violation. Like any standard here, skip anything tooling already enforces (lint rules, guardrails checks).

Each smell reads *what it is* → *how to fix*; match it against the diff:

- **Hardcoded value**: a color, spacing, radius, shadow, or type value written as a literal instead of a design token. → replace with the matching token; if none fits, that's a gap for `design-system-guardrails` to flag upstream, not a license to hardcode.
- **Off-system component**: a hand-rolled element duplicates something the design system already provides (a button built from a `<div>`, a modal reinventing its own focus trap). → swap in the system component.
- **Missing semantics**: interactive behavior built on non-semantic markup (`<div onClick>`, `<span role="button">` with no keyboard handling). → use the native element, or add the full ARIA-plus-keyboard contract if it truly can't be native.
- **Focus black hole**: a modal, drawer, or route change that doesn't move or trap focus, or a custom control with no visible focus state. → set focus on open/navigate, trap it, restore it on close.
- **Unlabeled control**: an input, icon button, or custom control with no accessible name. → add a label, `aria-label`, or visible text.
- **Fixed-viewport assumption**: layout, type, or spacing that only works at one breakpoint, or hardcodes pixel widths where the system has fluid/responsive primitives. → use the system's responsive tokens or patterns.
- **Prop drilling / duplicated state**: the same piece of state threaded through many components, or copied into two places that can drift apart. → lift the state, or reach for the project's shared state mechanism.
- **God component**: one component owns layout, data-fetching, and business logic together, so no part of it can be reused or tested alone. → split by responsibility.
- **Derived state stored as state**: a value computed from props or other state was captured in its own `useState`/store slice instead of computed on render. → compute it inline or in a memo; drop the extra state.
- **Silent loading/error state**: a component that fetches or mutates without rendering a loading, error, or empty state. → add the missing state; states are part of the component's contract, not an afterthought.

### 4. Spawn both sub-agents in parallel

**Standards sub-agent prompt** should include:

- The full diff command and commit list.
- The list of standards-source files you found in step 3, **plus the front-end baseline from step 3** pasted in full (the sub-agent has no other access to it).
- The brief: "Report, per file/hunk where relevant, (a) every place the diff violates a documented standard: cite the standard (file + the rule); and (b) any baseline smell you spot: name it and quote the hunk. Distinguish hard violations from judgement calls: documented-standard breaches can be hard, but baseline smells are always judgement calls, and a documented repo standard overrides the baseline. Skip anything tooling enforces. Under 400 words."

**Spec sub-agent prompt** should include:

- The diff command and commit list.
- The path or fetched contents of the spec or ticket.
- The brief: "Report: (a) requirements the spec asked for that are missing or partial — including states it implies (empty, loading, error); (b) behaviour in the diff that wasn't asked for (scope creep); (c) requirements that look implemented but where the implementation looks wrong. Quote the spec line for each finding. Under 400 words."

If the spec is missing, skip the Spec sub-agent and note this in the final report.

### 5. Aggregate

Present the two reports under `## Standards` and `## Spec` headings, verbatim or lightly cleaned. Do **not** merge or rerank findings, because the two axes are deliberately separate (see _Why two axes_).

End with a one-line summary: total findings per axis, and the worst issue _within each axis_ (if any). Don't pick a single winner across axes: that's the reranking the separation exists to prevent.

> **Personas:** a design lead without deep engineering background reads the Standards report differently than a design engineer would. When the audience is a lead, ask the Standards sub-agent to lead each finding with plain-language impact ("keyboard users can't close this modal") ahead of the citation, not the citation alone.

## Why two axes

A change can pass one axis and fail the other:

- Code that follows every standard but implements the wrong thing → **Standards pass, Spec fail.**
- Code that does exactly what the spec asked but breaks the project's conventions → **Spec pass, Standards fail.**

Reporting them separately stops one axis from masking the other.
