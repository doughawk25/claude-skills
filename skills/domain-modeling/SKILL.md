---
name: domain-modeling
description: Build and sharpen a project's design language. Use when discussing project terminology, naming components, patterns, flows, or states, writing or editing a CONTEXT.md, or recording or editing a design decision as an ADR.
---

# Domain Modeling

Actively build and sharpen the project's design language as you design. This is the *active* discipline: challenging terms, inventing edge-case scenarios, and writing the glossary and decisions down the moment they crystallise. (Merely *reading* `CONTEXT.md` for vocabulary is not this skill: that's a one-line habit any skill can do. This skill is for when you're changing the language, not just consuming it.)

## File structure

Most workspaces have a single context:

```
/
├── CONTEXT.md
├── docs/
│   └── adr/
│       ├── 0001-sheet-not-modal.md
│       └── 0002-single-page-checkout.md
└── ...
```

If a `CONTEXT-MAP.md` exists at the root, the workspace has multiple contexts. The map points to where each one lives:

```
/
├── CONTEXT-MAP.md
├── docs/
│   └── adr/                          ← project-wide decisions
├── checkout/
│   ├── CONTEXT.md
│   └── docs/adr/                     ← context-specific decisions
└── onboarding/
    ├── CONTEXT.md
    └── docs/adr/
```

Create files lazily: only when you have something to write. If no `CONTEXT.md` exists, create one when the first term is resolved. If no `docs/adr/` exists, create it when the first ADR is needed.

## During the session

### Challenge against the glossary

When the user uses a term that conflicts with the existing language in `CONTEXT.md`, call it out immediately. "Your glossary defines 'cancellation' as X, but you seem to mean Y. Which is it?"

### Sharpen fuzzy language

When the user uses vague or overloaded terms, propose a precise canonical term. "You're saying 'popup': do you mean the Sheet or the Tooltip? Those are different things."

### Discuss concrete scenarios

When relationships between concepts are being discussed, stress-test them with specific scenarios. Invent scenarios that probe edge cases and force the user to be precise about the boundaries between concepts.

### Cross-reference with the design

When the user states how something works, check whether the workspace agrees — design files, prototypes, specs. If you find a contradiction, surface it: "Your checkout flow dismisses the whole cart, but you just said items can be removed one at a time. Which is right?"

### Update CONTEXT.md inline

When a term is resolved, update `CONTEXT.md` right there. Don't batch these up: capture them as they happen. Use the format in [CONTEXT-FORMAT.md](./CONTEXT-FORMAT.md).

`CONTEXT.md` should be totally devoid of implementation details. Do not treat `CONTEXT.md` as a spec, a scratch pad, or a repository for implementation decisions. It is a glossary and nothing else.

### Offer ADRs sparingly

Only offer to create an ADR when all three are true:

1. **Hard to reverse**: the cost of changing your mind later is meaningful
2. **Surprising without context**: a future reader will wonder "why did they do it this way?"
3. **The result of a real trade-off**: there were genuine alternatives and you picked one for specific reasons

If any of the three is missing, skip the ADR. Use the format in [ADR-FORMAT.md](./ADR-FORMAT.md).
