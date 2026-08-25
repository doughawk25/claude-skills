# Logic Prototype

A single, self-contained HTML file (a **shareable demo**) that lets anyone drive an interaction model by clicking buttons. Use this when the question is about **flows, states, and transitions**: the kind of interaction model that looks reasonable in a flow diagram but only feels wrong once you push it through real cases.

Because it's one file with nothing to install, you can hand it to anyone — a designer, a PM, a domain expert, a stakeholder — and let them feel the model for themselves. So it speaks their language, not the implementation's.

## When this is the right shape

- "Does this multi-step form survive the user going back and editing step 1?"
- "What does undo mean once the user has done X then Y?"
- "What does the user see when an optimistic update fails halfway?"
- "Which actions should even be available in the draft state?"
- Anything where someone wants to **press buttons and watch the flow's state change**.

If the question is "what should this look like," this is the wrong branch. Use [UI.md](UI.md).

## Process

### 1. State the question

Before building anything, write down what interaction model and what question you're prototyping. One paragraph, at the top of the demo (in a visible intro, not just a comment). A logic prototype that answers the wrong question is pure waste, so make the question explicit so it can be checked later, whether the user is watching now or returning to it AFK.

### 2. Isolate the model in a portable module

Put the actual interaction model (the bit that's answering the question) in a single `<script>` block written as a small, pure module that could be lifted out and dropped into the real build later. The page around it is throwaway; this module isn't.

The right shape depends on the question:

- **A pure reducer**: `(state, action) => state`. Good when user actions are discrete events and the flow's state is a single value.
- **A state machine**: explicit states and transitions. Good when "which actions are even legal right now" is part of the question — usually the case for multi-step flows.
- **A small set of pure functions** over a plain data type. Good when there's no implicit current state, just transformations.
- **A module with a clear method surface** when the model genuinely owns ongoing internal state (an undo stack, a pending-saves queue).

Pick whichever shape best fits the question being asked, *not* whichever is easiest to wire to a page. Keep it pure: no DOM, no `document`, no button handlers reaching inside it. The page calls into it; nothing flows the other direction. This is what makes the prototype useful past its own lifetime: once the question's answered, the validated model lifts straight into the real implementation.

### 3. Build the shareable HTML file

One file, plain HTML/CSS/JS: no framework, no bundler, no server, everything inline so it opens by double-click and survives being emailed around. Anyone should be able to run it by opening it.

Write it for a non-developer. Every label is in **domain language**, not implementation terms: buttons and state read like the product, not the reducer. Explain in plain words what's happening.

Lay it out with a clean hierarchy, top to bottom:

1. **Title and one-line explanation** of what this demo lets you explore (the question from step 1).
2. **Current state**: the full relevant state, rendered as a readable panel (labelled fields, not a raw JSON dump), re-rendered after every click so the change is visible. Where it helps a non-developer follow, call out what just changed.
3. **Free-play buttons**: one button per user action, always available, so anyone can poke at the model in any order. Each click dispatches its action and re-renders the state.
4. **Guided walkthroughs**: a set of **scenarios**, one per tab. Each tab holds a short plain-language description of the scenario (the situation it sets up and what to watch for) and underneath it, the ordered **buttons to press** for that scenario. Each step is a real button: clicking it performs that action and moves to the next step. Starting a walkthrough resets to a known initial state so the scenario runs the same way every time.

Choose scenarios that demonstrate the awkward cases, the ones hard to reason about in a flow diagram: the happy path, a tricky edge case, an attempt at something that should be impossible.

Keep it beautiful but restrained: clean typography, generous spacing, one accent colour. No animations, no gimmicks: nothing that competes with the state and the buttons.

### 4. Hand it over

Send them the file, or open it for them. They'll click through the walkthroughs and free-play whenever they get to it; the interesting moments are when they say "wait, that shouldn't be possible" or "huh, I assumed X would be different"; those are the bugs in the _interaction model_, which is the whole point. If they want new actions or a new scenario, add them. Prototypes evolve.

### 5. Capture the answer and the prototype

Once the prototype has answered its question, capture the answer, then capture the prototype the way the [SKILL](SKILL.md) describes. The logic-specific mapping: the validated reducer / machine / function set lifts into the real implementation (the decision, absorbed); the HTML shell rides along to the throwaway branch or archive that keeps the prototype as a primary source, and being one self-contained file, it stays trivially re-runnable there.

## Anti-patterns

- **Don't harden it.** No tests, no defensive error handling. A prototype that needs those is no longer a prototype.
- **Don't wire it to real data.** Use in-memory state and realistic fake content unless the question is specifically about persistence.
- **Don't generalise.** No "what if we wanted to support X later." The prototype answers one question.
- **Don't blur the model and the page together.** If the pure module references the DOM, `document`, or button handlers, it's no longer liftable. Keep the page as a thin shell over a pure module.
- **Don't reach for a framework, bundler, or server.** One file the recipient double-clicks; an app that needs a dev server defeats "shareable".
- **Don't ship the HTML shell into the product.** The page is optimised for being clicked through by hand. The model behind it is the bit worth keeping.
