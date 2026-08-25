---
name: prototype
description: Build a throwaway prototype to answer one design question. Use when the user wants to check whether an interaction model works (a multi-step form, undo, optimistic states, a tricky flow) or wants to compare several visual directions for a screen side by side.
---

# Prototype

A prototype is **throwaway work that answers one question**. The question decides the shape.

## Pick a branch

Identify which question is being answered, using the user's prompt, the surrounding work, or by asking if the user is around:

- **"Does this interaction model work?"** → [LOGIC.md](LOGIC.md). A flow / state-machine demo: a single shareable HTML file (free-play buttons plus tabbed guided walkthroughs) that pushes the model through the cases that are hard to reason about on paper — multi-step forms, undo, optimistic states — and that anyone on the team can drive.
- **"What should this look like?"** → [UI.md](UI.md). Several radically different visual variations of one screen, switchable in place, so they can be compared side by side and judged against each other rather than in a vacuum.

The two branches produce very different artifacts, so getting this wrong wastes the whole prototype. If the question is genuinely ambiguous and the user isn't reachable, default to whichever branch better matches the surrounding work (a flow or state question → logic; a screen or component → UI) and state the assumption at the top of the prototype.

> **Personas:** A pure product designer may run the UI branch in Figma instead of code — variants become sibling frames flipped in presentation mode. The question-first discipline is identical either way: one question, stated up front, then the fastest artifact that answers it. The logic branch stays a single HTML file regardless of persona — it exists precisely so non-developers can click through the model.

## Rules that apply to both

1. **Throwaway from day one, and clearly marked as such.** Locate the prototype close to what it's prototyping (next to the page or flow in code; a dedicated page in the design file) so context is obvious, but name it so a casual reader can see it's a prototype, not the real design. For throwaway routes in code, obey whatever routing convention the project already uses; don't invent a new top-level structure.
2. **Trivial to open.** A UI prototype starts from one command in the project's task runner, or one shared link. A logic demo is a single HTML file the user double-clicks. Either way, no thinking required to start it.
3. **No persistence, no real mutations.** State lives in memory; content is realistic but fake. Persistence is never what the prototype is checking. If the question explicitly involves saved data, hit a scratch source with a clear "PROTOTYPE, wipe me" name.
4. **Skip the polish.** Only enough finish to judge the question being asked. No production hardening, no abstractions, no pixel-perfecting parts of the screen that aren't in question. The point is to learn something fast.
5. **Surface the state.** After every action (logic) or on every variant switch (UI), render the full relevant state or variant label so the user can see what changed.
6. **Capture it when done.** Fold any validated decision into the real design, then keep the prototype itself as a **primary source**: in code, commit it to a throwaway branch, out of main; in Figma, park it on a clearly named archive page. Capture the answer too — the verdict and the question it settled — in the brief, spec, or crit record. The main line keeps only the validated decision.
