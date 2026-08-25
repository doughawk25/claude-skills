---
name: diagnosing-ux-issues
description: Diagnosis loop for hard UX issues. Use when users are struggling, confused, dropping off, abandoning a flow, or "not getting it" — and the cause isn't obvious.
---

# Diagnosing UX Issues

A discipline for hard UX issues. Skip phases only when explicitly justified.

> **Routing:** UX issue or UI bug? If the build matches the design or spec and users still struggle anyway — confusing labels, a flow that doesn't click, drop-off with no rendering defect — that's a UX issue: this skill. If the build doesn't match the design or spec — wrong layout, a style that won't apply, state that gets stuck, an interaction that fires wrong — that's a UI bug: use `/diagnosing-ui-bugs` instead.

When exploring the design, read the design glossary (if it exists) to get a clear mental model of the relevant flows and patterns, and check design ADRs in the area you're touching.

## Redact

This skill has you quote recordings, analytics, and captured sessions. These carry real user data. **Redact every identifier first**: names, emails, account details, anything visible on a recorded screen — write `<REDACTED>` in its place. Quote only the moments that carry the signal.

If the redacted material is not enough to diagnose the issue, say so and ask the user.

## Phase 1: Build a feedback loop

**This is the skill.** Everything else is mechanical. If you have a **tight** way to reproduce the struggle on demand (one that shows _this_ confusion, not usability weather), you will find the cause; hypothesis-testing and probing all just consume it. If you don't have one, no amount of staring at screens will save you.

Spend disproportionate effort here. **Be aggressive. Be creative. Refuse to give up.**

### Ways to construct one, in roughly this order

1. **Scripted test task.** A written task ("Export last month's report") given to a fresh participant, that reliably reproduces the confusion.
2. **Session recording** showing the struggle, with timestamps on the moment it goes wrong.
3. **Analytics segment.** A funnel step with the drop-off, rage-click events, back-button loops, error rates — a saved query you can re-run.
4. **Support cluster.** Tickets or feedback describing the same confusion; extract the common task and turn it into #1.
5. **Prototype task run.** Rebuild just the suspect flow as a clickable prototype; run the task unmoderated.
6. **First-click / 5-second test.** If the struggle is "users can't find X" or "users misread the screen".
7. **Hallway test.** Five minutes, anyone nearby, the scripted task. Low fidelity beats no loop.
8. **Differential run.** Same task through the old design and the new one (or two variants); compare where behavior diverges.
9. **Bisection.** If the drop-off appeared between two releases, walk the versions with the same task until it appears.
10. **Structured observation session.** Last resort. If only a live human can reproduce it, drive the session with `observation-protocol.md` so the loop is still structured and the captures feed back to you.

> **Personas:** Design engineers often have analytics, console, and event data — lean on #3 and #9. Pure designers: recordings and scripted test tasks (#1, #2, #5) are your whole toolkit, and they are enough.

Build the right feedback loop, and the issue is 90% diagnosed.

### Tighten the loop

Treat the loop as a product. Once you have _a_ loop, **tighten** it:

- Can I make it faster? (Shorter task, fewer setup steps, unmoderated instead of scheduled.)
- Can I make the signal sharper? (Assert on the specific behavior — "hesitates >5s on the export button", "clicks Settings first" — not "seemed confused".)
- Can I make it more repeatable? (Same starting state, same script read verbatim, same device, fresh participants who haven't seen the flow.)

A loop that needs a week of recruiting is barely better than no loop; a same-day scripted task with a sharp pass/fail observation is tight, a diagnostic superpower.

### Intermittent struggles

The goal is not a clean repro but a **higher reproduction rate**. Run more participants, narrow the segment (first-time users, mobile, a specific entry point), add stress (time pressure, realistic distractions). A struggle that shows in half your sessions is diagnosable; one-in-a-hundred is not, so keep raising the rate until it's diagnosable.

### When you genuinely cannot build a loop

Stop and say so explicitly. List what you tried. Ask the user for: (a) access to recordings or analytics that show it, (b) budget/permission to run a scripted test task with real participants, or (c) permission to add temporary instrumentation to the live flow. Do **not** proceed to theorise about why users struggle without a loop.

### Completion criterion: a loop that shows the struggle

Phase 1 is done when the loop is **tight** and **struggle-capable**: you can name **one procedure** (a test-task script, a saved analytics query, a timestamped recording set) that you have **already run or watched at least once** (show what you ran and what it captured, redacted), and that is:

- [ ] **Struggle-capable**: it reproduces the **user's exact struggle** — the specific confusion, hesitation, or drop-off reported — so it can show the issue now and show it gone once fixed. Not "users completed the task"; it must be able to _catch this specific struggle_.
- [ ] **Repeatable**: same verdict each run (intermittent struggles: a pinned, high reproduction rate, per above).
- [ ] **Fast**: hours or a day, not weeks of recruiting.
- [ ] **Runnable on demand**: you can trigger it without waiting for organic traffic; a live human only via `observation-protocol.md`.

If you catch yourself theorising about why users struggle before this procedure exists, **stop: jumping straight to a hypothesis is the exact failure this skill prevents.** No reproducible struggle, no Phase 2.

## Phase 2: Reproduce + minimise

Run the loop. Watch the struggle appear.

Confirm:

- [ ] The loop produces the struggle the **user** described, not a different stumble that happens to be nearby. Wrong struggle = wrong fix.
- [ ] It reproduces across multiple runs or participants (or, for intermittent struggles, at a high enough rate to diagnose against).
- [ ] You have captured the exact symptom (the hesitation, the wrong click, the abandon point, the misreading) so later phases can verify the fix actually addresses it.

### Minimise

Once it reproduces, shrink the scenario to the **smallest task that still trips people**. Cut steps, screens, copy, options, and data **one at a time**, re-running the loop after each cut, and keep only what's load-bearing for the confusion.

Why bother: a minimal repro shrinks the hypothesis space in Phase 3 (fewer elements left to suspect) and becomes the clean crit-checklist question in Phase 5.

Done when **every remaining element is load-bearing**: removing any one of them makes the struggle disappear.

Do not proceed until you have reproduced **and** minimised.

## Phase 3: Hypothesise

Generate **3–5 ranked hypotheses** before testing any of them. Single-hypothesis generation anchors on the first plausible idea.

Each hypothesis must be **falsifiable**: state the prediction it makes.

> Format: "If <the ambiguous label> is the cause, then <renaming it> will remove the hesitation / <removing the nearby CTA> will make it worse."

If you cannot state the prediction, the hypothesis is a vibe: discard or sharpen it.

**Show the ranked list to the user before testing.** They often have context that re-ranks instantly ("we changed that copy last sprint"), or know hypotheses already ruled out by past research. Cheap checkpoint, big time saver. Don't block on it; proceed with your ranking if the user is AFK.

## Phase 4: Probe

Each probe must map to a specific prediction from Phase 3. **Change one variable at a time.**

Probe preference:

1. **Moderated think-aloud** on the minimised task, with one targeted question at the moment of struggle. One well-placed "what did you expect to happen?" beats ten variants.
2. **Single-variable variant.** Change exactly one element (label, position, order, default), re-run the loop, compare.
3. Never "redesign the screen and hope".

**Tag every probe variant** with a unique prefix, e.g. `[PROBE-a4f2]` in the frame or file name. Cleanup at the end becomes a single search. Untagged variants survive; tagged variants die.

> **Personas:** Design engineers can also probe with a targeted analytics event or console check at the boundary that distinguishes hypotheses — same rule: one event per prediction, tagged.

**Drop-off branch.** For funnel or conversion regressions, single sessions are usually wrong. Instead: establish a baseline measurement (completion rate, time-on-task, step conversion), then bisect designs or segments. Measure first, change second.

## Phase 5: Fix + regression check

Write the regression check **before the fix**, but only if there is a **correct seam** for it.

The seam is a **crit-checklist question**: a usability check, run at crits via `crit-loop`, that would catch this struggle if it crept back in. A correct seam is one where the question exercises the **real struggle** as users hit it. If the only available question is too shallow ("is the button visible?" when the struggle was a mental-model mismatch across three screens), a checklist question there gives false confidence.

**If no correct seam exists, that itself is the finding.** Note it. The struggle spans flows no crit covers — the crit process itself has a gap. Flag this for the next phase.

If a correct seam exists:

1. Turn the minimised repro into a crit-checklist question and append it to `CRIT-CHECKLIST.md` at the workspace root, beside `CONTEXT.md` (create the file if missing). One question per line, each with a pointer back to the originating issue or diagnosis. `crit-loop` reads this file when checkpoints are agreed.
2. Confirm the current design fails it.
3. Apply the fix.
4. Confirm the fixed design passes it.
5. Re-run the Phase 1 feedback loop against the original (un-minimised) scenario.

## Phase 6: Cleanup

Required before declaring done:

- [ ] Original struggle no longer reproduces (re-run the Phase 1 loop)
- [ ] Crit-checklist question added to `CRIT-CHECKLIST.md` (or absence of seam is documented)
- [ ] All `[PROBE-...]` variants removed (search the prefix)
- [ ] Throwaway prototypes deleted (or moved to a clearly-marked exploration area)
- [ ] The hypothesis that turned out correct is stated in the revision notes / design ADR, so the next designer learns
