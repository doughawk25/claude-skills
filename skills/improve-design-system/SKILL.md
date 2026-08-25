---
name: improve-design-system
description: Survey a design system for deepening opportunities — shallow components with 12-boolean surfaces, per-screen overrides that should be documented states, missing token seams, duplicated patterns — present them as a ranked before/after HTML report, then grill through whichever one you pick.
disable-model-invocation: true
---

# Improve Design System

Surface design-system friction and propose **deepening opportunities**: restructurings that turn shallow modules into deep ones. The aim is leverage for consumers and locality for maintainers.

This command is _informed_ by the project's design language and built on a shared design vocabulary:

- Call the Skill tool with "design-system-architecture" for the vocabulary (**module**, **interface**, **depth**, **seam**, **adapter**, **leverage**, **locality**) and its principles (the deletion test, "the interface is the review surface", "one adapter = hypothetical seam, two = real"). Use these terms exactly in every suggestion, and don't drift into "element," "asset," "API," or "boundary."
- The design language in `CONTEXT.md` gives names to good seams; ADRs record decisions this command should not re-litigate.

## Process

### 1. Explore

**Scope before you scan: YAGNI.** Deepening a module pays off by making future changes to it easier, so put extra weight on the parts of the system that are churning. Decide *where* to look before you look:

- If the user named a direction (a component, a pattern family, a pain point), take it, and skip the inference below.
- Otherwise, find the system's hot spots — the modules that keep coming up — and let those pull your attention first. Signals: recently edited library pages, detached instances, the same override appearing in crit after crit, screens teams keep rebuilding from scratch. If the churn is scattered with no clear hot spot, widen the net.

> **Personas:** pure designers survey the Figma libraries — component sets, variant matrices, styles and variables, and how instances actually behave on real screens. Design engineers survey the component code too — prop types, token files, and the per-screen overrides living in product code (`git log --oneline` finds the hot spots there). Same friction, two places it shows up.

Read the design glossary (`CONTEXT.md`) and any ADRs in the area you're touching first.

Then spawn a sub-agent to walk the system. Don't follow rigid heuristics; explore organically and note where you experience friction:

- Where does building one screen require hand-assembling many small pieces?
- Which components are **shallow**, with an interface nearly as complex as the behaviour it hides — 12 booleans, a variant matrix nobody can hold in their head?
- Where do per-screen redline overrides patch what should be a documented state or variant (no **locality**)?
- Where are token seams missing — the same raw hex or spacing value repeated across screens?
- Which patterns are duplicated across screens or teams and should unify behind one surface?
- Which modules can't be verified through their documented surface — reviewing them means detaching instances or reading internal layers?

Apply the **deletion test** to anything you suspect is shallow: would deleting it concentrate complexity, or just move it? A "yes, concentrates" is the signal you want.

> **In this setup:** design-system-guardrails' component-request backlog is a ready-made friction log — every filed request marks a place the published surface had a gap. Mine it before scanning cold.

### 2. Present candidates as an HTML report

Write a self-contained HTML file to the OS temp directory so nothing lands in the workspace. Resolve the temp dir from `$TMPDIR`, falling back to `/tmp` (or `%TEMP%` on Windows), and write to `<tmpdir>/design-system-review-<timestamp>.html` so each run gets a fresh file. Open it for the user (`xdg-open <path>` on Linux, `open <path>` on macOS, `start <path>` on Windows) and tell them the absolute path.

The report uses **Tailwind via CDN** for layout and styling, and **Mermaid via CDN** for diagrams where a graph/flow reliably communicates the structure. Mix Mermaid with hand-crafted CSS/SVG visuals: use Mermaid when relationships are graph-shaped (which screens consume which module, where overrides fan out), and hand-built divs/SVG when you want something more editorial (surface tables, mass diagrams, variant collapses). Each candidate gets a **before/after visualisation of the module's surface** — the props/variants/tokens a consumer meets, not code. Be visual.

For each candidate, render a card with:

- **Modules**: which components/tokens/patterns are involved, and where they live (library page, file)
- **Problem**: why the current shape is causing friction
- **Solution**: plain English description of what would change
- **Benefits**: explained in terms of locality and leverage, and how crits and design-reviews would improve
- **Before / After diagram**: side-by-side, custom-drawn, illustrating the shallowness and the deepening
- **Recommendation strength**: one of `Strong`, `Worth exploring`, `Speculative`, rendered as a badge

End the report with a **Top recommendation** section: which candidate you'd tackle first and why.

**Use CONTEXT.md vocabulary for the design language, and the design-system-architecture vocabulary for the system.** If `CONTEXT.md` defines "Order," talk about "the Order summary card," not "CardV2Final," and not "the order widget."

**ADR conflicts**: if a candidate contradicts an existing ADR, only surface it when the friction is real enough to warrant revisiting the ADR. Mark it clearly in the card (e.g. a warning callout: _"contradicts ADR-0007, but worth reopening because…"_). Don't list every theoretical restructure an ADR forbids.

See [HTML-REPORT.md](HTML-REPORT.md) for the full HTML scaffold, diagram patterns, and styling guidance.

Do NOT propose interfaces yet. After the file is written, ask the user: "Which of these would you like to explore?"

### 3. Grilling loop

Once the user picks a candidate, call the Skill tool with "grilling" to walk the decision tree with them: constraints, dependencies, the shape of the deepened module, what sits behind the seam, which crit checkpoints survive.

Side effects happen inline as decisions crystallize; call the Skill tool with "domain-modeling" to keep the design language current as you go:

- **Naming a deepened module after a concept not in `CONTEXT.md`?** Add the term to `CONTEXT.md`. Create the file lazily if it doesn't exist.
- **Sharpening a fuzzy term during the conversation?** Update `CONTEXT.md` right there.
- **User rejects the candidate with a load-bearing reason?** Offer an ADR, framed as: _"Want me to record this as an ADR so future system reviews don't re-suggest it?"_ Only offer when the reason would actually be needed by a future explorer to avoid re-suggesting the same thing; skip ephemeral reasons ("not worth it right now") and self-evident ones.
- **Want to explore alternative interfaces for the deepened module?** Call the Skill tool with "design-system-architecture" and use its design-it-twice parallel sub-agent pattern.
