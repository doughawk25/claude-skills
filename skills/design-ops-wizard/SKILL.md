---
name: design-ops-wizard
description: Generate a stage-by-stage walkthrough for design-ops steps only a human can do. Use when publishing a Figma library, wiring design tokens into a project, connecting accounts or integrations, setting up a handoff space, or granting file and team permissions. Don't invoke this for steps the agent can perform itself.
---

# Design Ops Wizard

A **wizard** walks a human, stage by stage, through a manual design-ops procedure that's tedious to do by hand and tedious to re-explain every time: publishing a library, wiring tokens, connecting an integration, granting file permissions, standing up a handoff space. It says exactly where to go and what to click, captures the values that come back (library links, team IDs, token file URLs, invite links), and records them in one named place — never scattered across chat.

The medium is a **walkthrough doc** built from [template.md](template.md): numbered stages with checkboxes, exact click-paths, capture fields, warnings before irreversible actions, and a closing Captured-values table. The template's conventions are identical in every wizard; that consistency is the point. **Your job is only to scope the procedure and author its stages.**

A walkthrough runs two ways: **live-guided** — you walk the human through it stage by stage in conversation, checking boxes in the doc as they go — or **self-serve** — hand the doc to whoever has the access, often an admin who isn't in this conversation. Ask which in step 1.

A wizard is ephemeral by default: built for one run, deleted when the job's done. Save it into the project docs only when it's a repeatable path — a library-publish ritual, new-hire access setup — that the next person should run instead of asking an agent.

> **Personas:** Design engineers: when most stages are terminal commands and the captured values belong in code (an env file, a tokens JSON), a runnable script can replace the doc — keep the same rules: one focused task per stage, confirm before anything irreversible, every value recorded in one named place. For pure designers and team leads, the doc is always the medium.

> **In this setup:** Before authoring a manual stage, check whether the Figma MCP can do it for you — creating variables, wiring token collections, editing files. The wizard covers only the residue: publish rights, org and team admin, billing, permissions, third-party dashboards.

## Process

### 1. Scope the procedure

Work out every manual step the human must take and every value captured along the way. Read the project first, don't ask cold:

- For setup: design-system docs, token files, existing handoff docs, integration settings — whatever names the accounts, tools, and permissions involved.
- For a migration or cutover (library swap, token rename, workspace move): the current state, the target state, and the irreversible actions between them.

Then show the user the ordered list of stages and the values each produces, and confirm: they may add, drop, or reorder. Also confirm **who runs it** — the user, or someone with admin rights they don't have — and whether it's live-guided or self-serve.

**Done when:** every stage is named in order, and for each captured value you know (a) where the human gets it, (b) where it's recorded (the doc's Captured-values table, plus anywhere else it must land), and (c) whether it's a secret. Secrets — API tokens, passwords — are entered directly where they're needed and never written in the doc; the doc records only that it was done and where.

### 2. Map each stage's journey

For each stage, write the precise path a human follows: which URL or app location to open, what to do there, where a value is shown, which capture field it fills: e.g. "Figma → Assets panel → Team library → Publish → copy the library link". Where you don't actually know the current UI, say so and ask the user or check the docs: never invent clicks that may not exist.

**Done when:** every stage traces to concrete instructions a stranger could follow.

### 3. Author the walkthrough

Copy `template.md` to the target path. Replace the example stages with one stage section per step, in dependency order. Update the stage count in the header.

Hold the bar the template sets: name the destination before asking for its value, one focused task per stage, a ⚠ warning before any irreversible action (unpublishing a library, deleting styles, revoking access, moving files between teams), every persisted value in the Captured-values table, secrets checked off but never transcribed.

### 4. Verify and hand off

- Don't perform it end-to-end yourself: the stages exist precisely because they need human hands or human rights.
- Trace it statically instead: every value from step 1 has a capture field and lands where step 1 said, every stage is followable by a stranger, every irreversible action has a warning.
- Tell the user how to run it — live-guided now, or send the doc to whoever holds the access. If it's a repeatable path, save it into the project docs and link it so the next person runs the doc instead of asking an agent.
