---
name: ask-doug
description: "Ask which skill or flow fits your design situation. A router over the skills in this set: the fragment → brief → explore → prototype → crit → spec → handoff main flow, its on-ramps, and everything standalone."
disable-model-invocation: true
---

# Ask Doug

You don't remember every skill, so ask.

A **flow** is a path through the skills. Most paths run along one **main flow**, and three **on-ramps** merge onto it. Everything else is standalone, or a vocabulary layer that runs underneath.

## The main flow: fragment → ship

The route most design work travels: **fragment → brief → explore → prototype → crit → spec → handoff**.

1. **Fragment.** Every design starts as one: a screenshot, a user complaint, a sentence from a meeting, a sketch on a napkin. A fragment isn't workable yet; the rest of the flow exists to make it so. Carry it straight to the brief. (If the fragment is *prose* you're mining — case-study material, a rationale you can't articulate yet — **`/writing-fragments`** works it first.)

2. **Brief** — **`/grill-me`** sharpens the fragment by interview into a brief. Start here either way. **Working in a workspace**: it's stateful, retaining what it learns in `CONTEXT.md` and design ADRs. **No workspace**: it runs the same `/grilling` interview stateless, saving nothing locally. One entry point; it reads the workspace to decide which mode it's in.

3. **Explore** — answer the brief's open questions before committing to a direction. Route each question by where its answer lives:
   - In the literature (competitor teardowns, HIG/Material, a11y standards, prior art) → **`/research`**, a background agent that leaves a cited file to feed back into the brief.
   - In someone else's head (a stakeholder, a subject-matter expert) → **`/to-questionnaire`**.
   - Only in a thing you can see or use → the prototype detour, next.

4. **Prototype** — **branch: can you settle every remaining question in conversation?** If a question needs a viewable, usable answer (does this flow feel right, what should this screen look like), detour through **`/prototype`**, bridged by **`/handoff`** in both directions (a prototype lives in its own directory, which is exactly what `/handoff` is for; see Phase boundaries):
   - **`/handoff`** out, then open a fresh session against that file,
   - **`/prototype`** to answer the question with a throwaway build: the LOGIC branch demos a flow or state model, the UI branch renders switchable visual variations,
   - **`/handoff`** back what you learned, and reference it from the original brief thread.

   > **Personas:** the bridge is for prototypes that get their own directory. Pure designers prototyping as Figma sibling frames stay in-session — no handoff ceremony.

   > **In this setup:** for the UI branch, scaffold with **monad** and let **design-system-guardrails** keep the variations inside the system.

5. **Crit** — the design doesn't leave exploration until it survives critique. **`/crit-loop`** agrees checkpoints up front, then runs critique → revise at each one, validating end-to-end user journeys before polishing any single screen. **`/design-review`** closes the stage with a two-axis review of the revision (Standards: design-system conventions plus a heuristic baseline; Spec: does the design answer the brief). Reach for `/crit-loop` on its own when you just want to work one concrete behaviour critique-first without a full spec, and `/design-review` on its own whenever you want to review a revision against a fixed point. **`/frontend-code-review`** is `/design-review`'s code-side sibling: the same two-axis shape (Standards: repo conventions plus a front-end baseline — tokens vs hardcoded values, a11y in code, responsive behaviour, state management; Spec: does the code match the spec or ticket) run on a front-end branch or PR instead of a design artifact.

6. **Spec** — **branch: is this a multi-session build?**
   - **Yes** → **`/to-spec`** (turn the thread into a design spec: problem, solution, exhaustive user stories, empty/loading/error states, a11y notes, measurement), then **`/to-tickets`** to split it into tracer-bullet tickets — each one a **complete user journey** through the design, not one screen — each declaring its **blocking edges**. On a local tracker that's one file per ticket under `.scratch/<feature>/issues/`, worked blockers-first by hand; on a real tracker the edges become native blocking links, so any ticket whose blockers are done can be grabbed: kick off **`/implement`** per ticket, **`/clear`ing context between each one**. Each ticket is self-contained, so the last one's context is disposable.
   - **No** → **`/implement`** right here, in the same context window.

   Either way, **`/implement`** builds each ticket to the spec by driving **`/crit-loop`** internally (checkpoints agreed, one journey at a time), then closes out by running **`/design-review`** before shipping.

7. **Handoff** — ship it.

   > **Personas:** for a pure designer, "ship" means publish the file and **`/handoff`** a portable doc to whoever builds it. For a design engineer, it means commit and publish the build. For a design lead, it means the tickets landing in the tracker and the handoff ritual running — `/to-tickets` and `/handoff` are the whole job.

### Context hygiene

Keep stages 1–6 in **one unbroken context window** (don't compact or clear until after `/to-tickets`) so the brief, the crit findings, and the spec all build on the same thinking. Each `/implement` then starts fresh, working from the ticket.

The limit on this is the **[smart zone](https://www.aihero.dev/ai-coding-dictionary/smart-zone)**: the window (~150k tokens on state-of-the-art models) within which the model still reasons sharply. If a session approaches it before `/to-tickets`, don't push on degraded; `/compact` at the nearest phase boundary and carry on (see Phase boundaries).

## On-ramps

A starting situation that generates work, then merges onto the main flow.

- **Design requests and feedback piling up** → **`/triage`**. It moves requests through the triage roles — needs-brief, blocked-on-research, in-crit, ready-to-build, declined — and produces agent-ready briefs, which **`/implement`** later picks up.

  Triage is only for requests **you didn't create**: bug-shaped feedback, incoming feature asks, anything that arrives raw. Tickets that `/to-tickets` produced are already agent-ready, so **don't triage them**.

- **The build doesn't match the design and it's not obvious why** → **`/diagnosing-ui-bugs`**. For the hard ones: layout that breaks, a style that won't apply, state that gets stuck, an interaction that races. It refuses to theorise until it has a **tight feedback loop** (a failing component test, a Playwright script, a DevTools repro that already shows *this* bug), then fixes and locks the fix down with a regression test. Sibling to **`/diagnosing-ux-issues`**: UI bug when the build is wrong, UX issue when the design itself is the problem.

- **Users are struggling somewhere** → **`/diagnosing-ux-issues`**. For the hard ones: the drop-off that resists a first glance, the intermittent confusion, the regression that crept in between two known-good releases. It refuses to theorise until it has a **tight feedback loop** (a reproducible user struggle — a recording, a test task, an analytics segment that already shows *this* struggle), then fixes and locks the fix down with a validation check added to the crit checklist. Its post-mortem hands off to **`/improve-design-system`** when the real finding is that the system has no good seam to stop this class of issue.

- **A huge, foggy effort: a full redesign, a design-system migration, a multi-screen flow too big for one session** → **`/wayfinder`**, the most cognitively demanding flow here. When the way from here to the destination isn't visible yet, it charts a **shared map** of **decision tickets** on the tracker and resolves them one at a time, producing **decisions, not deliverables**, until the fog is pushed back and the way is clear. Where **`/grill-me`** sharpens an idea you can hold in one session, wayfinder is for the idea you can't, and it's slower and denser, so save it for exactly that, never a well-scoped feature.

  When the map clears, **it hands off, it doesn't design**: merge onto the main flow at **`/to-spec`**, which collapses the map's linked decisions into a buildable plan, then `/to-tickets` and `/implement` as usual. Looping the map straight into `/implement` skips that collapse and throws the linked detail away, so go straight to `/implement` only when the effort turned out genuinely small.

## Design-system health

Not feature work, just upkeep.

- **`/improve-design-system`** runs whenever you have a spare moment to keep the system good for designers and agents to operate in. It surfaces **deepening opportunities** as a ranked before/after HTML report; picking one _generates an idea_ you can take into the main flow at `/grill-me`. It's the survey that finds the candidates; **`/design-system-architecture`** (below) is the bench you design the chosen one on.

## Vocabulary underneath

Two model-invoked references that run *beneath* the other skills, each the single source of truth for its vocabulary. Reach for them directly when the **words**, not the process, are the problem; or let the skills above pull them in.

- **`/domain-modeling`**: sharpen the project's *design* language: challenge a fuzzy term, resolve an overloaded word ("card" doing three jobs), record a hard-to-reverse design decision as an ADR. It's the active discipline `/grill-me` drives, in a workspace, to keep `CONTEXT.md` a clean glossary.
- **`/design-system-architecture`** is the deep-component vocabulary (module, interface, depth, seam, adapter, leverage, locality) for designing a component's *shape*: a lot of behaviour behind a small variant surface at a clean seam. `/crit-loop` and `/improve-design-system` both speak it.

## Phase boundaries

A **phase** is a chunk of work inside a session: the briefing, the exploration, the crit. At the **boundary** between two of them you have five options, and picking between them is the fuzziest decision in this whole map:

- **Continue**: stay put. Costs nothing, loses nothing.
- **`/clear`**: empty the window, when nothing here matters to what's next.
- **`/handoff`** writes a portable markdown file. Narrow: only for a **new harness**, a **new workspace**, a **colleague**, or forking a side task **mid-phase**. What it buys is portability.
- **Subagent**: send a tightly-scoped task to its own window and get a report back.
- **`/compact`** compresses this context and seeds a fresh session with it. The **default**, at the bottom of the tree rather than the first reach.

Read [PHASE-BOUNDARIES.md](PHASE-BOUNDARIES.md) for the ordered tree: the five questions, the reasoning behind each branch, and why the primary-source cost makes **Continue** the one to rule out first. Make the decision **at** a boundary; mid-phase, continue or split the rest into subagents.

## Standalone

Off the main flow entirely.

- **`/grill-me`**: the relentless interview that sharpens a plan or design — one entry point for both modes. **Working in a workspace**: it's stateful, driving `/domain-modeling` alongside the interview to leave a paper trail in `CONTEXT.md` and design ADRs. **No workspace** (sharpening a pitch, a portfolio piece, a piece of writing, anything with no project folder under it): it's stateless, saving nothing locally and building no `CONTEXT.md`. No user-facing choice between two grills — it detects the workspace itself.
- **`/grilling`** is the interview primitive itself: rounds, the frontier, facts are the agent's job and decisions are yours. `/grill-me` is the named way in, and `/triage`, `/wayfinder` and `/improve-design-system` all run it internally. Reach for it directly only when you want the interview with no wrapper around it.
- **`/prototype`** is a small, throwaway build that answers one design question: does this interaction model feel right, or what should this UI look like. Throwaway is a constraint on how it's built, not a promise to destroy it: the answer folds into the real design, and the prototype itself is kept as a **primary source** — a `prototype/<name>` branch out of main, or a clearly-labelled exploration page in the design file — pointed at from the ticket. It's the detour in stage 4 of the main flow, but reach for it any time a design question is hard to settle on paper.
- **`/research`**: delegate reading legwork to a **background agent**: it investigates a question against **primary sources** (competitor teardowns, platform guidelines, a11y standards, UX literature), then leaves a cited Markdown file in the workspace. Keep working while it reads. The file it produces is something to take *into* the main flow at `/grill-me`, since research feeds the thinking rather than replacing it.
- **`/to-questionnaire`** comes in when the thing blocking you isn't in your head or the workspace but in **someone else's**, and it writes them a questionnaire to fill in. It's the inverse of `/grill-me`: instead of interviewing you about the subject, it interviews you about the **send** (who it's going to, what you need back) and aims the questions at the gap. What comes back is material for `/grill-me` or `/to-spec`.
- **`/design-ops-wizard`** is for the steps only a **human** can take: publishing a Figma library, wiring tokens into the pipeline, connecting accounts and integrations, setting up handoff tooling. It generates an interactive walkthrough that opens each URL, captures each value, and records where it landed, so the procedure stops being something you re-explain to an agent every time. Model-invoked, so the agent reaches for it the moment it hits a wall only you can pass. If the agent could just do it itself, it should; this is for where a human is genuinely in the loop.
- **`/wait-what`** is the corrective for a message that didn't land. Use it mid-conversation, inside any other skill, and the agent re-pitches what it just said with the context you were missing, in plain English, using the `CONTEXT.md` vocabulary. It works after the fact; `/grill-me` is the upfront cure, because a shared language agreed early is what stops the jargon arriving at all.
- **`/loop-me`** finds the recurring design-ops workflows worth systematising — the weekly crit, the handoff ritual, the triage sweep — and grills you into a spec for each one.
- **`/teach`**: learn a concept over multiple sessions — typography, interaction patterns, a11y — using the current directory as a stateful workspace.
- **The writing trio** — **`/writing-fragments`** → **`/writing-beats`** → **`/writing-shape`** — takes a piece of design writing (a case study, a rationale doc, a portfolio piece) from mined fragments to found beats to a shaped draft. `/writing-fragments` is also the front door to the main flow's fragment stage when the fragment is prose.
- **`/writing-for-agents`** is the reference for writing documents agents consume: skills, AGENTS.md, briefs and crit records, pointed-at docs.
- **`/claude-handoff`** is `/handoff`'s sibling for delegation: instead of writing a file you carry, it hands the conversation to a **background agent** that keeps working while you don't.
- **`/git-guardrails-claude-code`** is a safety hook that blocks destructive git commands. Set-and-forget, not a flow.

  > **Personas:** only relevant if you prototype in code — pure designers can skip it.

## Precondition

**`/setup-design-skills`**: run before your first design flow to configure where briefs, specs, and crit records live (GitHub, GitLab, Notion, or local markdown), the triage vocabulary, and the glossary/ADR layout the other skills assume. **`/to-spec`**, **`/to-tickets`**, **`/triage`**, **`/design-review`**, and **`/implement`** all read what it writes.
