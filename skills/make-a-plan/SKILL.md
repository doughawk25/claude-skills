---
name: make-a-plan
description: The front door for any coding task, on any tool. Interview the user first, confirm a short brief BEFORE any code exists, then plan, break into workstreams, and delegate execution to smaller-model subagents. Use this for ANY request to build, create, fix, scaffold, redesign, or change software — UI work, scripts, components, pages, integrations — even when the user doesn't say "plan" or "agents". "Build X", "make me a Y", "fix these", "clean this up" all qualify. Skip only for trivial one-line edits.
---

# Make a plan

The front door for any coding task. Two phases: **Brief** (interview → confirmed brief, before any code exists), then **Plan & execute** (decompose → delegate to subagents → verify).

Why this exists: it controls prompt quality at the source. A two-minute interview surfaces the states, edge cases, and audience the request left implicit — and over time it teaches the requester to write better prompts. And the top-level session (the most capable model) is worth more as planner and reviewer than as the hands; execution goes to smaller, parallel subagents.

## Phase 1 — Brief

Interview the user before writing anything. Calibrate depth to the task: **2–3 questions for small tasks, deeper intake for larger work.** Use AskUserQuestion where available (batch questions in one call); otherwise ask in plain text. Don't interrogate — ask only what actually changes what you'd build, and propose defaults for the rest.

Adapt questions to the domain:

- **UI / front end:** states (empty, loading, error, success), breakpoints, which existing components/design system to use, audience, light/dark
- **Scripts / CLI / automation:** inputs and their formats, outputs and where they land, edge cases and failure behavior, run environment
- **Data work:** source of truth, expected volume, what "done" looks like, who consumes the result
- **Integrations / APIs:** auth, rate limits, failure/retry behavior, sandbox vs. production

Then write a **short brief** — a few lines, not a spec:

```
## Brief
**Goal:** what we're building, in one sentence
**Scope:** what's in / what's explicitly out
**Key decisions:** the answers that shape the build (states, formats, components…)
**Done means:** how we'll verify it works
```

**The user confirms the brief before any code exists.** This is the point of the skill — don't start implementing on an unconfirmed brief. If the user has clearly pre-answered everything or says "just go", note the brief and proceed.

## Phase 2 — Plan & execute

For non-trivial work, draft a plan from the brief, break it into workstreams, and delegate.

**The split:** the top-level session does architecture, decomposition, writing subagent prompts, resolving conflicts, reviewing results, and talking to the user. Subagents do everything mechanical or self-contained — file edits, component builds, scaffolding from a reference, test runs, QA sweeps, Figma pushes, browser verification, migrations.

Pick the model per task (Agent tool `model` parameter):

- `haiku` — repetitive, well-specified work: scaffolding from an approved reference, mechanical refactors, running tests and reporting output
- `sonnet` — standard implementation and QA: building a component to spec, fixing a described bug, verification passes
- Omit (inherit top model) — only when the subtask itself needs hard judgment

Also match the *agent type* to the job, not just the model: use specialized agents where they exist (e.g. Explore for codebase search, a code-review agent for review passes) instead of general-purpose for everything — a tuned agent with the right toolset beats a generic one at the same model size.

**Delegation rules:**

1. **Self-contained prompts.** Each agent starts blank: give exact file paths, the reference pattern to follow, the relevant lines of the brief, acceptance criteria, and what to return.
2. **Batch independent agents in one message** so they run concurrently — serial spawning throws away the point.
3. **Verify with a different agent than the one that implemented** (or review the diff at top level). Never trust the implementer's self-report alone.
4. **Route follow-ups to the agent that owns the file** via SendMessage rather than spawning a competitor or editing inline.

**Graceful degradation:** on tools without subagents (claude.ai, other surfaces), keep the same discipline — confirmed brief, written plan with the same workstream breakdown — and execute sequentially yourself, checking in at workstream boundaries.

## When to skip

Trivial one-liners and config tweaks: skip the interview, just do them. But if you catch yourself three files deep in mechanical edits with no brief and no agents, stop — this skill should have fired.
