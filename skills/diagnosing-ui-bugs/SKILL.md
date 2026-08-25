---
name: diagnosing-ui-bugs
description: Diagnosis loop for hard front-end bugs. Use when the build doesn't match the design or spec — layout breaks, a style won't apply, a component's state gets stuck, an interaction misfires or races — and the cause isn't obvious from a glance.
---

# Diagnosing UI Bugs

A discipline for hard front-end bugs: layout, rendering, styling, state, and interaction bugs in coded prototypes and product UI. Skip phases only when explicitly justified.

> **Routing:** UI bug or UX issue? If the build doesn't match the design or spec — wrong layout, a style that won't apply, state that gets stuck, an interaction that fires wrong — that's a UI bug: this skill. If the build matches the design and users still struggle anyway — confusing labels, a flow that doesn't click, drop-off with no rendering defect — that's a UX issue: use `/diagnosing-ux-issues` instead.

When exploring the codebase, read `CONTEXT.md` (if it exists) to get a clear mental model of the relevant components and modules, and check ADRs in the area you're touching.

## Redact

This skill has you show commands, outputs, screenshots, and captured artifacts. **Redact every secret first**: write `<REDACTED>` in its place. Build loops against env vars, so the credential stays in the environment rather than in what you show. Screenshots and session replays carry real user data (names, emails, account details visible on screen) as often as they carry auth headers: quote or crop only the region that carries the signal.

If the redacted output is not enough to diagnose the bug, say so and ask the user.

## Phase 1: Build a feedback loop

**This is the skill.** Everything else is mechanical. If you have a **tight** pass/fail signal for the bug (one that goes red on _this_ bug), you will find the cause; bisection, hypothesis-testing, and instrumentation all just consume it. If you don't have one, no amount of staring at code or squinting at the screen will save you.

Spend disproportionate effort here. **Be aggressive. Be creative. Refuse to give up.**

### Ways to construct one, in roughly this order

1. **Failing component test** at whatever seam reaches the bug: a render test (React Testing Library, Vue Test Utils), a hook/state-machine unit test, a visual regression test (screenshot diff against a committed baseline).
2. **Browser DevTools script** against a running dev server: a console snippet that reads computed styles, DOM structure, or the component tree (React/Vue DevTools) and asserts on it.
3. **CLI invocation** — a build or snapshot script, diffing rendered HTML/CSS output against a known-good snapshot.
4. **Headless browser script** (Playwright / Puppeteer) that drives the UI and asserts on DOM state, console errors, network calls, or a pixel diff.
5. **Replay a captured trace.** Save a real session recording, network payload, or event log to disk; replay it through the component in isolation.
6. **Throwaway harness.** A Storybook story or isolated sandbox route that renders just the buggy component with the minimal props/state that trigger it.
7. **Property / fuzz loop.** If the bug is "sometimes renders wrong", sweep random prop combinations, viewport widths, or content lengths and look for the failure mode.
8. **Bisection harness.** If the bug appeared between two known states (commit, deploy, dependency bump), automate "boot at state X, check, repeat" so you can `git bisect run` it.
9. **Differential loop.** Run the same props/route through old-version vs new-version (or two browsers, two viewports) and diff the rendered output.
10. **HITL bash script.** Last resort. If a human must click, drag, resize, or hover, drive _them_ with `scripts/hitl-loop.template.sh` so the loop is still structured. Captured output feeds back to you.

Build the right feedback loop, and the bug is 90% fixed.

### Tighten the loop

Treat the loop as a product. Once you have _a_ loop, **tighten** it:

- Can I make it faster? (Mount just the component, skip the app shell, cache setup.)
- Can I make the signal sharper? (Assert on the specific computed style / DOM attribute / state value, not "didn't crash".)
- Can I make it more deterministic? (Pin viewport size, freeze animations/transitions, mock timers, seed random content, isolate network.)

A 30-second flaky loop is barely better than no loop; a 2-second deterministic one is tight, a debugging superpower.

### Non-deterministic bugs

Race conditions in UI state (two effects fighting over the same field, a stale closure, an out-of-order async response) rarely reproduce on demand. The goal is not a clean repro but a **higher reproduction rate**. Loop the trigger 100×, throttle the network to widen timing windows, inject artificial delays into one of the racing calls, parallelise. A 50%-flake bug is debuggable; 1% is not, so keep raising the rate until it's debuggable.

### When you genuinely cannot build a loop

Stop and say so explicitly. List what you tried. Ask the user for: (a) access to whatever environment reproduces it, (b) a redacted captured artifact (session recording, HAR file, console log dump, screenshot with DevTools open), or (c) permission to add temporary instrumentation. Do **not** proceed to hypothesise without a loop.

### Completion criterion: a tight loop that goes red

Phase 1 is done when the loop is **tight** and **red-capable**: you can name **one command** (a script path, a test invocation, a Playwright run) that you have **already run at least once** (show the invocation and its output, redacted), and that is:

- [ ] **Red-capable**: it drives the actual bug's component/state path and asserts the **user's exact symptom** — the specific visual break, the stuck state, the misfiring interaction. Not "renders without erroring"; it must be able to _catch this specific bug_.
- [ ] **Deterministic**: same verdict every run (flaky/race bugs: a pinned, high reproduction rate, per above).
- [ ] **Fast**: seconds, not minutes.
- [ ] **Agent-runnable**: you can run it unattended; a human in the loop only via `scripts/hitl-loop.template.sh`.

If you catch yourself reading code to build a theory before this command exists, **stop: jumping straight to a hypothesis is the exact failure this skill prevents.** No red-capable command, no Phase 2.

## Phase 2: Reproduce + minimise

Run the loop. Watch it go red as the bug appears.

Confirm:

- [ ] The loop produces the failure mode the **user** described, not a different glitch that happens to be nearby. Wrong bug = wrong fix.
- [ ] The failure is reproducible across multiple runs (or, for race conditions, reproducible at a high enough rate to debug against).
- [ ] You have captured the exact symptom (a screenshot of the broken layout, the wrong computed style, the stuck state value, the console error) so later phases can verify the fix actually addresses it.

> **In this setup:** if Figma MCP is connected, pull the spec's rendered node (`get_screenshot` / `get_design_context`) and diff it against the app's current render. That turns "looks off" into a specific, capturable divergence — a spacing value, a missing state, a wrong breakpoint — which is exactly what the loop needs to assert on.

### Minimise

Once it's red, shrink the repro to the **smallest scenario that still goes red**. Cut props, parent components, state, content, and steps **one at a time**, re-running the loop after each cut, and keep only what's load-bearing for the failure.

Why bother: a minimal repro shrinks the hypothesis space in Phase 3 (fewer moving parts left to suspect) and becomes the clean regression test in Phase 5.

Done when **every remaining element is load-bearing**: removing any one of them makes the loop go green.

Do not proceed until you have reproduced **and** minimised.

## Phase 3: Hypothesise

Generate **3–5 ranked hypotheses** before testing any of them. Single-hypothesis generation anchors on the first plausible idea.

Each hypothesis must be **falsifiable**: state the prediction it makes.

> Format: "If <X> is the cause, then <changing Y> will make the bug disappear / <changing Z> will make it worse."

Common front-end culprits worth ranking against: CSS cascade/specificity conflicts, a missing or stale stacking context (z-index), a flex/grid sizing assumption that breaks at this content length or breakpoint, a stale closure or memoized value, an effect race (two async updates landing out of order), a hydration mismatch between server and client render, event bubbling/propagation hitting the wrong handler.

If you cannot state the prediction, the hypothesis is a vibe: discard or sharpen it.

**Show the ranked list to the user before testing.** They often have domain knowledge that re-ranks instantly ("we just touched that component's CSS module"), or know hypotheses they've already ruled out. Cheap checkpoint, big time saver. Don't block on it; proceed with your ranking if the user is AFK.

## Phase 4: Instrument

Each probe must map to a specific prediction from Phase 3. **Change one variable at a time.**

Tool preference:

1. **Browser DevTools breakpoint / React or Vue DevTools state inspector** if the env supports it. One breakpoint on the render or effect beats ten `console.log`s.
2. **Targeted logs** at the boundaries that distinguish hypotheses (an effect's dependency array, a reducer action, the moment a style is computed).
3. Never "log everything and grep".

**Tag every debug log** with a unique prefix, e.g. `[DEBUG-a4f2]`. Cleanup at the end becomes a single grep. Untagged logs survive; tagged logs die.

**Perf branch.** For jank, layout thrash, or paint regressions, logs are usually wrong. Instead: establish a baseline measurement (DevTools Performance panel, Lighthouse, `performance.now()` around the suspect render), then bisect. Measure first, fix second.

## Phase 5: Fix + regression test

Write the regression test **before the fix**, but only if there is a **correct seam** for it.

A correct seam is one where the test exercises the **real bug pattern** as it occurs at the call site: the right component depth, the right async timing, the right viewport/content combination. If the only available seam is too shallow (a unit test on a leaf component when the bug needs its parent's state, a static snapshot that can't replicate a race), a regression test there gives false confidence.

**If no correct seam exists, that itself is the finding.** Note it. The codebase architecture is preventing the bug from being locked down. Flag this for the next phase.

If a correct seam exists:

1. Turn the minimised repro into a failing test at that seam (component test, visual regression test, or Playwright assertion).
2. Watch it fail.
3. Apply the fix.
4. Watch it pass.
5. Re-run the Phase 1 feedback loop against the original (un-minimised) scenario.

> **In this setup:** run the fix past `design-system-guardrails` before calling it done. A one-off inline style or a hardcoded value that happens to patch the symptom trades one divergence from the design system for the divergence you just fixed — reach for the existing token or component instead.

## Phase 6: Cleanup

Required before declaring done:

- [ ] Original repro no longer reproduces (re-run the Phase 1 loop)
- [ ] Regression test passes (or absence of seam is documented)
- [ ] All `[DEBUG-...]` instrumentation removed (`grep` the prefix)
- [ ] Throwaway prototypes, Storybook stories, and sandbox routes deleted (or moved to a clearly-marked debug location)
- [ ] The hypothesis that turned out correct is stated in the commit / PR message, so the next debugger learns
