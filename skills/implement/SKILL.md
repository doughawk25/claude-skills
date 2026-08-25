---
name: implement
description: "Build a piece of design work from a spec or set of tickets: crit at agreed checkpoints, verify, review, ship."
disable-model-invocation: true
---

Implement the work described by the user in the spec or tickets.

Specs and tickets live where `docs/agents/issue-tracker.md` says. If that file is missing, tell the user to run `/setup-design-skills`.

Use /crit-loop where possible, at pre-agreed checkpoints.

Run checks appropriate to the medium regularly, and a full pass once at the end:

- Coded work: design-system-guardrails and lint.
- Design files: spec coverage, plus the states checklist (empty, loading, error, edge content).

Once done, use /design-review to review the work.

Ship it.

> **Personas:** "ship" diverges. Design engineer: commit the work to the current branch. Pure designer / team lead: publish the file and hand off — link it from the ticket or spec and mark the work ready for review.
